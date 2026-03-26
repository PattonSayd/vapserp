package vasp.backend.service.movement;

import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.*;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.common.StockMovementListDto;
import vasp.backend.dto.movement.warehouseEntry.*;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;
import vasp.backend.enums.movement.StockTransactionType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.repositories.movement.StockMovementRepository;
import vasp.backend.service.movement.common.BaseMovementService;
import vasp.backend.service.movement.common.BaseMovementUpdateService;
import vasp.backend.service.movement.serialNumber.SerialNumberMovementService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;
import vasp.backend.validator.movement.WarehouseEntryValidator;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import java.util.function.Consumer;

@Service
public class WarehouseEntryService extends BaseService<StockMovement, StockMovementRepository> {

    //Business Operation
    private static final String businessOperation = ModuleItemEnum.TRANSFER_ENTRY_WAREHOUSE_DOCUMENT.name();
    //Entity Manager
    private final EntityManager entityManager;
    private final WarehouseEntryValidator validator;
    private final SerialNumberMovementService serialNumberMovementService;
    private final BaseMovementMapper baseMovementMapper;
    private final DocumentNumberService documentNumberService;
    private final BaseMovementUpdateService baseMovementUpdater;

    public WarehouseEntryService(StockMovementRepository warehouseRepository,
                                 PrivilegeService privilegeService,
                                 UserService userService,
                                 EntityManager entityManager,
                                 WarehouseEntryValidator validator,
                                 SerialNumberMovementService serialNumberMovementService,
                                 BaseMovementMapper baseMovementMapper,
                                 DocumentNumberService documentNumberService,
                                 BaseMovementUpdateService baseMovementUpdater) {
        super(warehouseRepository, privilegeService, userService);
        this.entityManager = entityManager;
        this.validator = validator;
        this.serialNumberMovementService = serialNumberMovementService;
        this.baseMovementMapper = baseMovementMapper;
        this.documentNumberService = documentNumberService;
        this.baseMovementUpdater = baseMovementUpdater;
    }

    /**
     * Retrieves a paginated list of warehouse entry stock movements based on the provided filter and pagination settings.
     *
     * @param filter   The specification filter to apply to the stock movements.
     * @param pageable The pagination information including page number, size, and sorting.
     *
     * @return A paginated list of StockMovementListDto representing the warehouse entries.
     */
    @Transactional(readOnly = true)
    public Page<StockMovementListDto> getAll(Specification<StockMovement> filter, Pageable pageable) {

        Specification<StockMovement> spec = Specification
                .where(documentSecurity(StockMovement.class))
                .and(filter)
                .and((root, query, cb) ->
                        cb.equal(root.get("documentType"), StockDocumentType.WAREHOUSE_ENTRY_VOUCHER)
                );
        //Page Result
        Page<StockMovement> movementsPage = findAllSecuredPage(spec, pageable);
        //List of Data
        List<StockMovementListDto> mappedList = movementsPage.getContent().stream()
                .map(this::toWarehouseReceiptReadDto)
                .toList();

        return new PageImpl<>(mappedList, pageable, movementsPage.getTotalElements());
    }


    /**
     * Finds a warehouse entry stock movement by its ID.
     *
     * @param id The UUID of the stock movement to retrieve.
     *
     * @return A WarehouseEntryReadDto representing the found stock movement.
     *
     * @throws NotFoundException if no stock movement with the given ID is found.
     */
    @Transactional(readOnly = true)
    public WarehouseEntryReadDto findById(UUID id) {
        StockMovement movement = repository
                .findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.WAREHOUSE_ENTRY_VOUCHER)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));
        // ✅ Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

        // ✅ Map line details
        List<WarehouseEntryDetailsReadDto> mappedDetails = movement.getLines().stream()
                .map(line -> {
                    // 🧱 Map associated colors, sizes, and serial numbers
                    List<NamedRef> colors = BaseMovementService.mapColorsToNamedRefs(line);
                    List<NamedRef> sizes = BaseMovementService.mapSizesToNamedRefs(line);
                    List<NamedRef> serials = BaseMovementService.mapSerialNumbersToNamedRefs(line);

                    return WarehouseEntryDetailsReadDto.fromEntity(line, colors, sizes, serials);
                })
                .toList();
        // ✅ Build the final DTO
        return WarehouseEntryReadDto.fromEntity(movement, mappedDetails, totalAmount, totalQuantity);
    }

    /**
     * Maps a StockMovement entity to a StockMovementListDto for warehouse receipt entries.
     *
     * @param movement The StockMovement entity to map.
     *
     * @return A StockMovementListDto representing the mapped stock movement.
     */
    private StockMovementListDto toWarehouseReceiptReadDto(StockMovement movement) {
        // ✅ Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

        return StockMovementListDto.fromEntity(movement, totalQuantity, totalAmount);
    }


    /**
     * Updates an existing warehouse entry stock movement based on the provided update DTO.
     *
     * @param docId     The UUID of the stock movement to update.
     * @param updateDto The WarehouseEntryUpdateDto containing the updated fields and line details.
     *
     * @return A DocumentResponseDto containing the ID, document serial, and document number of the updated stock movement.
     *
     * @throws NotFoundException if no stock movement with the given ID is found.
     */
    @Transactional
    public DocumentResponseDto update(UUID docId, WarehouseEntryUpdateDto updateDto) {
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

    private void mapLines(List<JsonPatchRequest<WarehouseEntryDetailsUpdateDto>> movementLines, StockMovement movement) {
        // Create a map for O(1) lookups instead of O(n) streams for each patch
        for (var thisLine : movementLines) {
            WarehouseEntryDetailsUpdateDto dto = thisLine.getValue();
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

    /**
     * Adds a new line to the given StockMovement based on the provided DTO.
     *
     * @param movement The StockMovement entity to which the new line will be added.
     * @param dto      The WarehouseEntryDetailsUpdateDto containing the details for the new line.
     */
    private void addNewLine(StockMovement movement, WarehouseEntryDetailsUpdateDto dto) {
        StockMovementLine movementLine = new StockMovementLine();
        movementLine.setStockMovement(movement);
        baseMovementUpdater.updateBaseLineFields(movementLine, dto);
        applyReferenceIfPresent(dto.toWarehouseId(), Warehouse.class, movementLine::setToWarehouse);
        // Additional fields can be set here as needed
        movementLine.setTransactionType(StockTransactionType.STOCK_OPENING_BALANCE);
        movementLine.setMovementType(StockMovementType.INBOUND);
        movementLine.setDocumentType(StockDocumentType.WAREHOUSE_ENTRY_VOUCHER);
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
    private void updateLineOperation(StockMovement movement, WarehouseEntryDetailsUpdateDto dto) {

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
        // 🧩 Update toWarehouse if present
        applyReferenceIfPresent(dto.toWarehouseId(), Warehouse.class, existingLine::setToWarehouse);
        // Additional fields can be updated here as needed
        movement.getLines().add(existingLine);
    }

    /// 🧩 Helper to apply reference if JsonNullable is present
    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    /**
     * Creates warehouse receipt entries based on the provided DTO.
     * Each detail in the DTO results in a separate StockMovement record.
     *
     * @param dto The WarehouseReceiptCreteDto containing receipt details.
     */
    @Transactional
    public DocumentResponseDto create(WarehouseEntryCreateDto dto) {
        //Validate DTO
        validator.validate(dto);
        //New-doc
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);
        // 🧾  Create doc
        StockMovement movement = WarehouseEntryCreateDto.toEntity(dto, baseMovementMapper, nextDocNumber);
        // 🧾 Document Metadata
        movement.setDocumentType(StockDocumentType.WAREHOUSE_ENTRY_VOUCHER);
        // 🏗️ Build StockMovement Lines from DTO
        movement.setLines(buildStockLines(dto, movement));
        // 💾 Save
        StockMovement saved = repository.save(movement);
        // ✅ Response DTO
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    /**
     * Builds a list of StockMovementLine entities from the provided WarehouseEntryCreateDto.
     *
     * @param dto      The WarehouseEntryCreateDto containing the details for each line.
     * @param movement The StockMovement entity to which the lines will be associated.
     *
     * @return A list of StockMovementLine entities.
     */
    private List<StockMovementLine> buildStockLines(WarehouseEntryCreateDto dto, StockMovement movement) {
        return dto.details().stream()
                .map(detail -> {
                    // 🏗  Necessary References
                    Warehouse toWarehouse = ref(Warehouse.class, detail.toWarehouseId());
                    // Build line entity
                    StockMovementLine line = WarehouseEntryDetailsCreateDto.toEntity(detail, movement, baseMovementMapper, toWarehouse);
                    // 🔄 Transaction Context
                    line.setTransactionType(StockTransactionType.STOCK_OPENING_BALANCE);
                    line.setMovementType(StockMovementType.INBOUND);
                    line.setDocumentType(StockDocumentType.WAREHOUSE_ENTRY_VOUCHER);
                    // Set additional fields
                    line.setCostPrice(detail.netAmount());
                    // Extra References
                    line.setToWarehouse(ref(Warehouse.class, detail.toWarehouseId()));
                    // Batch
                    line.setBatch(ref(Batch.class, detail.batchId()));
                    //Serial numbers
                    if (detail.serialNumbers() != null && !detail.serialNumbers().isEmpty()) {
                        List<SerialNumberMovement> serialNumbers = serialNumberMovementService.buildAndValidateWithString(detail.serialNumbers(), line);
                        line.setSerialNumbers(serialNumbers);
                    }

                    return line;
                })
                .toList();
    }

    /// 🏗️ Helper to get entity reference by ID
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    /**
     * Returns the business operation identifier for this service.
     *
     * @return A string representing the business operation.
     */
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
