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
import vasp.backend.dto.movement.warehouseShipping.*;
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
import java.time.LocalDate;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

@Service
public class WarehouseShippingService extends BaseService<StockMovement, StockMovementRepository> {
    private static final String businessOperation = ModuleItemEnum.INTER_WAREHOUSE_SHIPPING_DOCUMENT.name();

    private final EntityManager entityManager;
    private final SerialNumberMovementService serialNumberMovementService;
    private final SizeMovementService sizeMovementService;
    private final ColorMovementService colorMovementService;
    private final BaseMovementMapper baseMovementMapper;
    private final DocumentNumberService documentNumberService;
    private final BaseMovementUpdateService baseMovementUpdater;

    public WarehouseShippingService(StockMovementRepository stockMovementRepository,
                                    PrivilegeService privilegeService,
                                    UserService userService,
                                    EntityManager entityManager,
                                    SerialNumberMovementService serialNumberMovementService,
                                    SizeMovementService sizeMovementService,
                                    ColorMovementService colorMovementService,
                                    BaseMovementMapper baseMovementMapper,
                                    DocumentNumberService documentNumberService,
                                    BaseMovementUpdateService baseMovementUpdater) {
        super(stockMovementRepository, privilegeService, userService);
        this.entityManager = entityManager;
        this.serialNumberMovementService = serialNumberMovementService;
        this.sizeMovementService = sizeMovementService;
        this.colorMovementService = colorMovementService;
        this.baseMovementMapper = baseMovementMapper;
        this.documentNumberService = documentNumberService;
        this.baseMovementUpdater = baseMovementUpdater;
    }

    /**
     * Retrieve a paginated list of Warehouse Shipping documents with filtering
     *
     * @param filter   Specification for filtering StockMovement entities
     * @param pageable Pageable object for pagination
     *
     * @return Page of WarehouseShippingListDto containing document summaries
     */
    @Transactional(readOnly = true)
    public Page<WarehouseShippingListDto> getAll(Specification<StockMovement> filter, Pageable pageable) {
        //:User Permission and Filtering
        Specification<StockMovement> spec =
                Specification.where(documentSecurity(StockMovement.class))
                        .and(filter)
                        .and((root,
                              query, cb) -> cb.equal(root.get("documentType"),
                                StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER));

        return findAllSecuredPage(spec, pageable).map(movement -> {

            // ✅ Precompute totals efficiently
            BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
            // 💰 Calculate total net amount of all lines
            BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);
            // ✅ Build the final DTO
            return WarehouseShippingListDto.fromEntity(movement, movement.getLines().getFirst(), totalAmount, totalQuantity);
        });
    }

    /**
     * Find a Warehouse Shipping document by its ID and map to DTO
     *
     * @param id UUID of the Warehouse Shipping document
     *
     * @return WarehouseShippingDto containing document details
     */
    @Transactional(readOnly = true)
    public WarehouseShippingDto findDtoById(UUID id) {
        StockMovement movement = repository
                .findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));

        // ✅ Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

        // ✅ Map line details
        List<WarehouseShippingDetailsDto> mappedDetails = movement.getLines().stream()
                .map(line -> {
                    // 🧱 Map associated colors, sizes, and serial numbers
                    List<NamedRef> colors = BaseMovementService.mapColorsToNamedRefs(line);
                    List<NamedRef> sizes = BaseMovementService.mapSizesToNamedRefs(line);
                    List<NamedRef> serials = BaseMovementService.mapSerialNumbersToNamedRefs(line);

                    return WarehouseShippingDetailsDto.fromEntity(line, colors, sizes, serials);
                })
                .toList();
        // ✅ Build the final DTO
        return WarehouseShippingDto.fromEntity(movement, mappedDetails, totalAmount, totalQuantity);
    }

    /**
     * Toggle the delivered status of a specific line in a Warehouse Shipping document
     *
     * @param id         UUID of the Warehouse Shipping document
     * @param lineNumber Line number to toggle delivered status
     */
    @Transactional
    public Boolean toggleDelivered(UUID id, Integer lineNumber) {
        Optional<StockMovement> movement = repository.findByIdAndDocumentTypeOrderByCreatedAtDesc(id,
                StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER);

        if (movement.isPresent()) {
            Optional<StockMovementLine> line = movement.get()
                    .getLines()
                    .stream()
                    .filter(l -> Objects.equals(l.getLineNumber(), lineNumber))
                    .findFirst();

            if (line.isPresent()) {
                if (line.get().isDelivered()) {
                    line.get().setDeliveryDate(null);
                } else {
                    line.get().setDeliveryDate(LocalDate.now());
                }
                line.get().setDelivered(!line.get().isDelivered());
                serialNumberMovementService.updateSerialNumberMovementsForDeliveryStatus(line.get());
                colorMovementService.updateColorMovementsForDeliveryStatus(line.get());
                sizeMovementService.updateSizeMovementsForDeliveryStatus(line.get());
                //repository.save(movement.get());
                return true;
            }
        }
        throw new NotFoundException("Document with id " + id.toString() + " and Line number " + lineNumber.toString() + " not found");
    }

    @Transactional
    public DocumentResponseDto update(UUID docId, WarehouseShippingUpdateDto updateDto) {
        //Find by id
        StockMovement movement = repository.findById(docId)
                .orElseThrow(() -> new NotFoundException("Warehouse count entry not found : " + docId));
        // 🧩 Apply all base movement fields via helper
        baseMovementUpdater.createBaseFields(movement, updateDto);
        // 🧩 Apply all lines
        if (updateDto.details() != null && !updateDto.details().isEmpty()) {
            mapLines(updateDto.details(), movement);
        }
        // ▶️ Save
        StockMovement saved = repository.save(movement);

        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    private void mapLines(List<JsonPatchRequest<WarehouseShippingDetailsUpdateDto>> movementLines, StockMovement movement) {
        // Create a map for O(1) lookups instead of O(n) streams for each patch
        for (var thisLine : movementLines) {
            WarehouseShippingDetailsUpdateDto dto = thisLine.getValue();
            JsonPatchRequest.Operation operation = thisLine.getOperation();

            if (operation == JsonPatchRequest.Operation.REMOVE) {
                // Remove existing line
                baseMovementUpdater.handleLineRemove(movement, dto.id());

            } else if (operation == JsonPatchRequest.Operation.REPLACE) {
                // Update existing line
                updateLineOperation(movement, dto);
            } else if (operation == JsonPatchRequest.Operation.ADD) {
                addNewLine(movement, dto);
            }
        }
    }

    private void addNewLine(StockMovement movement, WarehouseShippingDetailsUpdateDto dto) {
        StockMovementLine movementLine = new StockMovementLine();
        movementLine.setStockMovement(movement);
        baseMovementUpdater.updateBaseLineFields(movementLine, dto);
        movementLine.setTransactionType(StockTransactionType.STOCK_OPENING_BALANCE);
        movementLine.setMovementType(StockMovementType.INBOUND);
        movement.setDocumentType(StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER);

        movement.getLines().add(movementLine);
    }

    /**
     * Updates an existing line in the given StockMovement based on the provided DTO.
     *
     * @param movement The StockMovement entity containing the line to be updated.
     * @param dto      The WarehouseEntryDetailsUpdateDto containing the updated details for the line.
     *
     * @throws ValidationException if the line ID is not provided in the DTO.
     * @throws NotFoundException   if no line with the given ID is found in the StockMovement.
     */
    private void updateLineOperation(StockMovement movement, WarehouseShippingDetailsUpdateDto dto) {

        if (!JsonNullableUtils.checkIfPresent(dto.id())) {
            throw new ValidationException("Stock Movement Line ID must be provided for update operation.");
        }
        // Update existing line
        StockMovementLine existingLine = movement.getLines().stream()
                .filter(line -> line.getId().equals(dto.id().get()))
                .findFirst()
                .orElseThrow(() -> new NotFoundException("Stock Movement Line not found: " + dto.id().get()));
        // 🧾 Update base line fields
        baseMovementUpdater.updateBaseLineFields(existingLine, dto);
        // Additional fields can be updated here as needed
        movement.getLines().add(existingLine);
    }

    /**
     * Create a new Warehouse Shipping document
     *
     * @param dto WarehouseShippingCreateDto containing document details
     *
     * @return DocumentResponseDto with created document metadata
     */
    @Transactional
    public DocumentResponseDto createWarehouseShipping(@Valid WarehouseShippingCreateDto dto) {

        //🆕 Get Next Document Number
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);

        // 🏗️ Build StockMovement Entity
        StockMovement movement = WarehouseShippingCreateDto.toEntity(dto, baseMovementMapper, nextDocNumber);
        // 🧾 Document Metadata
        movement.setDocumentType(StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER);
        // 🧾 Build Lines
        movement.setLines(buildStockLines(dto, movement));
        // 💾 Save to DB
        StockMovement saved = repository.save(movement);
        // Return Response DTO
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    /**
     * Build stock movement lines from DTO details
     *
     * @param dto      WarehouseShippingCreateDto containing line details
     * @param movement StockMovement entity to associate lines with
     *
     * @return List of constructed StockMovementLine entities
     */
    private List<StockMovementLine> buildStockLines(WarehouseShippingCreateDto dto, StockMovement movement) {

        return dto.details().stream()
                .map(detail -> {
                    //Main Details
                    StockMovementLine line = WarehouseShippingDetailsCreateDto.toEntity(detail, movement, baseMovementMapper);
                    // 🧱 References
                    line.setStock(ref(Stock.class, detail.productId()));
                    line.setUnit(ref(StockUnit.class, detail.stockUnitId()));
                    line.setProject(ref(Project.class, detail.projectId()));
                    line.setResponsibilityCenter(ref(ResponsibilityCenter.class, detail.responsibilityCenterId()));
                    line.setToWarehouse(ref(Warehouse.class, dto.toWarehouseId()));
                    line.setFromWarehouse(ref(Warehouse.class, dto.fromWarehouseId()));
                    line.setShippingWarehouse(ref(Warehouse.class, dto.shippingWarehouseId()));

                    // Sizes
                    if (detail.sizes() != null && !detail.sizes().isEmpty()) {
                        List<SizeMovement> sizes = sizeMovementService.buildAndValidate(detail.sizes(), line);
                        line.setSizes(sizes);
                    }
                    // Color
                    if (detail.colors() != null && !detail.colors().isEmpty()) {
                        List<ColorMovement> colors = colorMovementService.buildAndValidate(detail.colors(), line);
                        line.setColors(colors);
                    }

                    // Serial Numbers
                    if (detail.serialNumbers() != null && !detail.serialNumbers().isEmpty()) {
                        List<SerialNumberMovement> serialNumbers = serialNumberMovementService.buildAndValidateWithUUID(detail.serialNumbers(), line);
                        line.setSerialNumbers(serialNumbers);
                    }

                    return line;
                }).toList();
    }

    /// 🧩 Helper to apply reference if JsonNullable is present
    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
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
