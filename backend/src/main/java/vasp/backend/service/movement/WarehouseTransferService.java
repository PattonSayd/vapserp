package vasp.backend.service.movement;

import jakarta.persistence.EntityManager;
import jakarta.validation.Valid;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.*;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryDetailsUpdateDto;
import vasp.backend.dto.movement.warehouseTransfer.*;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;
import vasp.backend.enums.movement.StockTransactionType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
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
public class WarehouseTransferService extends BaseService<StockMovement, StockMovementRepository> {
    private static final String businessOperation = ModuleItemEnum.INTER_WAREHOUSE_TRANSFER_DOCUMENT.name();

    private final EntityManager entityManager;
    private final SerialNumberMovementService serialNumberMovementService;
    private final BaseMovementMapper baseMovementMapper;
    private final BaseMovementUpdateService baseMovementUpdater;
    private final DocumentNumberService documentNumberService;

    public WarehouseTransferService(StockMovementRepository stockMovementRepository,
                                    PrivilegeService privilegeService,
                                    UserService userService,
                                    EntityManager entityManager,
                                    SerialNumberMovementService serialNumberMovementService,
                                    BaseMovementMapper baseMovementMapper,
                                     BaseMovementUpdateService baseMovementUpdater,
                                    DocumentNumberService documentNumberService
    ) {
        super(stockMovementRepository, privilegeService, userService);
        this.entityManager = entityManager;
        this.serialNumberMovementService = serialNumberMovementService;
        this.baseMovementMapper = baseMovementMapper;
        this.baseMovementUpdater = baseMovementUpdater;
        this.documentNumberService = documentNumberService;
    }

    @Transactional(readOnly = true)
    public Page<WarehouseTransferListDto> getAll(Specification<StockMovement> filter, Pageable pageable) {
        //:User Permission and Filtering
        Specification<StockMovement> spec =
                Specification.where(documentSecurity(StockMovement.class))
                        .and(filter)
                        .and((root,
                              query, cb) -> cb.equal(root.get("documentType"),
                                StockDocumentType.INTER_WAREHOUSE_DISPATCH_VOUCHER));

        return findAllSecuredPage(spec, pageable).map(movement -> {
            // ✅ Precompute totals efficiently
            BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
            // 💰 Calculate total net amount of all lines
            BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

            return WarehouseTransferListDto.fromEntity(movement, movement.getLines().getFirst(), totalAmount, totalQuantity);
        });
    }

    @Transactional(readOnly = true)
    public WarehouseTransferDto findDtoById(UUID id) {

        StockMovement movement = repository
                .findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.INTER_WAREHOUSE_DISPATCH_VOUCHER)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));

        // ✅ Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

        // ✅ Map line details
        List<WarehouseTransferDetailsDto> mappedDetails = movement.getLines().stream()
                .map(line -> {
                    //colors
                    List<NamedRef> colors = baseMovementUpdater.getMovementColors(line);
                    //sizes
                    List<NamedRef> sizes = baseMovementUpdater.getMovementSizes(line);
                    //serial numbers
                    List<NamedRef> serials = baseMovementUpdater.getSerialNumbers(line);

                    return WarehouseTransferDetailsDto.fromEntity(line, colors, sizes, serials);
                })
                .toList();

        return WarehouseTransferDto.fromEntity(movement, totalAmount, totalQuantity, mappedDetails);
    }

    @Transactional
    public DocumentResponseDto createWarehouseTransfer(@Valid WarehouseTransferCreateDto dto) {

        // 🆔 Generate Document Number
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);

        // 🏗️ Build Stock Movement Entity from DTO via helper
        StockMovement movement = WarehouseTransferCreateDto.toEntity(dto, baseMovementMapper, nextDocNumber);
        // 🧾 Document Metadata
        movement.setDocumentType(StockDocumentType.INTER_WAREHOUSE_DISPATCH_VOUCHER);
        // 🏷️ Group Codes
        movement.setReturn(false);
        // 🧱 Build Lines
        movement.setLines(buildStockLines(dto, movement));
        //save
        StockMovement saved = repository.save(movement);
        //response
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    @Transactional
    public DocumentResponseDto update(UUID docId, WarehouseTransferUpdateDto updateDto) {
        //Find by id
        StockMovement movement = repository.findById(docId)
                .orElseThrow(() -> new NotFoundException("Warehouse count entry not found : " + docId));
        // 🧩 Apply all base movement fields via helper
        baseMovementUpdater.createBaseFields(movement, updateDto);
        // 🧩 Apply all lines
        if(updateDto.details() != null && !updateDto.details().isEmpty()){
            mapLines(updateDto.details(), movement,updateDto.fromWarehouseId(),updateDto.toWarehouseId());
        }
        // ▶️ Save
        StockMovement saved = repository.save(movement);
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }


    private void mapLines(List<JsonPatchRequest<WarehouseTransferDetailsUpdateDto>> movementLines, StockMovement movement
    ,JsonNullable<UUID> fromWarehouseId,JsonNullable<UUID> toWarehouseId) {
        // Create a map for O(1) lookups instead of O(n) streams for each patch
        for (var thisLine : movementLines) {
            WarehouseTransferDetailsUpdateDto dto = thisLine.getValue();
            JsonPatchRequest.Operation  operation = thisLine.getOperation();

            if (operation == JsonPatchRequest.Operation.REMOVE) {
                // Remove existing line
                baseMovementUpdater.handleLineRemove(movement,dto.id());

            }else if (operation == JsonPatchRequest.Operation.REPLACE) {
                // Update existing line
                updateLineOperation(movement,dto);
            }else if (operation == JsonPatchRequest.Operation.ADD) {
                addNewLine(movement, dto);
            }
        }
    }

    private void updateLineOperation(StockMovement movement, WarehouseTransferDetailsUpdateDto dto) {

        if(!JsonNullableUtils.checkIfPresent(dto.id()))
        {
            throw new ValidationException("Stock Movement Line ID must be provided for update operation.");
        }
        // Update existing line
        StockMovementLine existingLine = movement.getLines().stream()
                .filter(line -> line.getId().equals(dto.id().get()))
                .findFirst()
                .orElseThrow(() -> new NotFoundException("Stock Movement Line not found: " + dto.id().get()));
        // 🧾 Update base line fields
        baseMovementUpdater.updateBaseLineFields(existingLine, dto);
        // 🧩 Update toWarehouse if present
        applyReferenceIfPresent(dto.toWarehouseId(), Warehouse.class, existingLine::setToWarehouse);
        // Additional fields can be updated here as needed
        movement.getLines().add(existingLine);
    }

    private void addNewLine(StockMovement movement, WarehouseTransferDetailsUpdateDto dto) {
        StockMovementLine movementLine = new StockMovementLine();
        movementLine.setStockMovement(movement);
        baseMovementUpdater.updateBaseLineFields(movementLine, dto);
        applyReferenceIfPresent(dto.toWarehouseId(), Warehouse.class, movementLine::setToWarehouse);
        movementLine.setTransactionType(StockTransactionType.STOCK_OPENING_BALANCE);
        movementLine.setMovementType(StockMovementType.INBOUND);
        movementLine.setDocumentType(StockDocumentType.WAREHOUSE_ENTRY_VOUCHER);
        movement.getLines().add(movementLine);
    }

    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    /// 🏗️ Build StockMovement Entity from DTO
    private List<StockMovementLine> buildStockLines(WarehouseTransferCreateDto dto, StockMovement movement) {

        return dto.details().stream()
                .map(detail -> {
                    // Warehouses
                    Warehouse from = ref(Warehouse.class, dto.fromWarehouseId());
                    Warehouse to = ref(Warehouse.class, dto.toWarehouseId());
                    //Main Details
                    StockMovementLine line = WarehouseTransferDetailsCreateDto.toEntity(from,to,detail, movement, baseMovementMapper);
                    // 🧱 References
                    line.setStockMovement(movement);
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
}
