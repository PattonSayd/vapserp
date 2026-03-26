package vasp.backend.service.movement;

import jakarta.persistence.EntityManager;
import jakarta.validation.Valid;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.productTransferSlip.*;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryDetailsUpdateDto;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryUpdateDto;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.movement.StockMovementRepository;
import vasp.backend.service.movement.color.ColorMovementService;
import vasp.backend.service.movement.common.BaseMovementService;
import vasp.backend.service.movement.common.BaseMovementUpdateService;
import vasp.backend.service.movement.serialNumber.SerialNumberMovementService;
import vasp.backend.service.movement.size.SizeMovementService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import java.util.function.Consumer;

@Service
public class ProductTransferSlipService extends BaseService<StockMovement, StockMovementRepository> {
    private static final String businessOperation = ModuleItemEnum.PRODUCT_TRANSFER_SLIP.name();

    private final EntityManager entityManager;
    private final SerialNumberMovementService serialNumberMovementService;
    private final SizeMovementService sizeMovementService;
    private final ColorMovementService colorMovementService;
    private final BaseMovementMapper baseMovementMapper;
    private final BaseMovementUpdateService baseMovementUpdater;
    private final DocumentNumberService documentNumberService;

    public ProductTransferSlipService(StockMovementRepository stockMovementRepository,
                                      PrivilegeService privilegeService,
                                      UserService userService,
                                      EntityManager entityManager,
                                      SerialNumberMovementService serialNumberMovementService,
                                      SizeMovementService sizeMovementService,
                                      ColorMovementService colorMovementService,
                                      BaseMovementMapper baseMovementMapper,
                                      BaseMovementUpdateService baseMovementUpdater,
                                      DocumentNumberService documentNumberService) {
        super(stockMovementRepository, privilegeService, userService);
        this.entityManager = entityManager;
        this.serialNumberMovementService = serialNumberMovementService;
        this.sizeMovementService = sizeMovementService;
        this.colorMovementService = colorMovementService;
        this.baseMovementMapper = baseMovementMapper;
        this.baseMovementUpdater = baseMovementUpdater;
        this.documentNumberService = documentNumberService;
    }

    @Transactional(readOnly = true)
    public Page<ProductTransferSlipListDto> getAll(Specification<StockMovement> filter, Pageable pageable) {
        // User Permission and Filtering
        Specification<StockMovement> spec =
                Specification.where(documentSecurity(StockMovement.class))
                        .and(filter)
                        .and((root, query, cb) ->
                                cb.equal(root.get("documentType"), StockDocumentType.STOCK_ADJUSTMENT_VOUCHER));

        // Fetch and Map
        return findAllSecuredPage(spec, pageable).map(movement -> {
            BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
            // 💰 Calculate total net amount of all lines
            BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);
            // Map to DTO
            return ProductTransferSlipListDto.fromEntity(movement, movement.getLines().getFirst(), totalAmount, totalQuantity);
        });
    }


    @Transactional(readOnly = true)
    public ProductTransferSlipDto findDtoById(UUID id) {
        StockMovement movement = repository
                .findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.STOCK_ADJUSTMENT_VOUCHER)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));
        // ✅ Precompute totals efficiently
        // ⚖️ Calculate total quantity of all lines
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);
        // ✅ Map line details
        List<ProductTransferSlipDetailsDto> mappedDetails = movement.getLines().stream()
                .map(line -> {
                    // 🧱 Map associated colors, sizes, and serial numbers
                    List<NamedRef> colors = BaseMovementService.mapColorsToNamedRefs(line);
                    List<NamedRef> sizes = BaseMovementService.mapSizesToNamedRefs(line);
                    List<NamedRef> serials = BaseMovementService.mapSerialNumbersToNamedRefs(line);

                    return ProductTransferSlipDetailsDto.fromEntity(line, colors, sizes, serials);
                })
                .toList();
        // ✅ Build the final DTO
        return ProductTransferSlipDto.fromEntity(movement, mappedDetails, totalAmount, totalQuantity);
    }

    @Transactional
    public DocumentResponseDto createProductTransferSlip(@Valid ProductTransferSlipCreateDto dto) {
        // 📄 Generate Document Number
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);
        // 🏗️ Build Entity
        StockMovement movement = ProductTransferSlipCreateDto.toEntity(dto, baseMovementMapper, nextDocNumber);
        // 🧾 Document Metadata
        movement.setDocumentType(StockDocumentType.STOCK_ADJUSTMENT_VOUCHER);
        // ↩️ Non-returnable
        movement.setReturn(false);
        // 🧩 Apply all lines
        movement.setLines(buildStockLines(dto, movement));
        // ▶️ Save
        StockMovement saved = repository.save(movement);
        // ✅ Response
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    /// 🏗️ Build StockMovement Entity from DTO
    private List<StockMovementLine> buildStockLines(ProductTransferSlipCreateDto dto, StockMovement movement) {

        return dto.details().stream()
                .map(detail -> {
                    //Main Details
                    StockMovementLine line = ProductTransferSlipDetailsCreateDto.toEntity(detail, movement, baseMovementMapper);

                    if (detail.stockMovementType() == StockMovementType.INBOUND) {
                        line.setToWarehouse(ref(Warehouse.class, dto.warehouseId()));
                    } else if (detail.stockMovementType() == StockMovementType.OUTBOUND) {
                        line.setFromWarehouse(ref(Warehouse.class, dto.warehouseId()));
                    }

                    // Serial Numbers
                    if (detail.serialNumbers() != null && !detail.serialNumbers().isEmpty()) {
                        List<SerialNumberMovement> serialNumbers = serialNumberMovementService.buildAndValidateWithUUID(detail.serialNumbers(), line);
                        line.setSerialNumbers(serialNumbers);
                    }

                    return line;
                }).toList();
    }


    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    @Transactional
    public DocumentResponseDto update(UUID id, @Valid WarehouseCountEntryUpdateDto updateDto) {
        //Find by id
        StockMovement movement = repository.findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.STOCK_ADJUSTMENT_VOUCHER)
                .orElseThrow(() -> new NotFoundException("Warehouse count entry not found : " + id));

        baseMovementUpdater.createBaseFields(movement, updateDto);

        // 🧩 Apply all lines
        if(updateDto.details() != null && !updateDto.details().isEmpty()){
            mapLines(updateDto.details(), movement);
        }
        // ▶️ Save
        StockMovement saved = repository.save(movement);
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    private void mapLines(List<JsonPatchRequest<WarehouseCountEntryDetailsUpdateDto>> movementLines, StockMovement movement) {
        // Create a map for O(1) lookups instead of O(n) streams for each patch
        for (var thisLine : movementLines) {
            var dto = thisLine.getValue();
            var operation = thisLine.getOperation();

            if (operation == JsonPatchRequest.Operation.REMOVE) {
                if (dto.id() != null && dto.id().get() != null) {
                    // Mark for removal (avoid ConcurrentModificationException)
                    movement.getLines().removeIf(u -> u.getId().equals(dto.id().get()));
                }
            }else{
                StockMovementLine movementLine = new StockMovementLine();
                baseMovementUpdater.updateBaseLineFields(movementLine, dto);
                applyReferenceIfPresent(dto.toWarehouseId(), Warehouse.class, movementLine::setToWarehouse);
                movementLine.setMovementType(StockMovementType.INBOUND);
            }
        }
    }

    private <T, E> void applyReferenceIfPresent(JsonNullable<T> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }
}
