package vasp.backend.service.movement;

import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.common.StockMovementListDto;
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitCreateDto;
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitDetailsCreateDto;
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitDetailsReadDto;
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitReadDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryDetailsUpdateDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryUpdateDto;
import vasp.backend.entities.Expense;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.batch.Batch;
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
public class WarehouseConsumableExitService extends BaseService<StockMovement, StockMovementRepository> {

    private static final String businessOperation = ModuleItemEnum.CONSUMABLE_EXIT_WAREHOUSE_DOCUMENT.name();
    private final EntityManager entityManager;
    private final BaseMovementMapper movementMapper;
    private final SerialNumberMovementService serialNumberMovementService;
    private final SizeMovementService sizeMovementService;
    private final ColorMovementService colorMovementService;
    private final DocumentNumberService documentNumberService;
    private final BaseMovementUpdateService baseMovementUpdater;

    public WarehouseConsumableExitService(StockMovementRepository warehouseRepository,
                                          PrivilegeService privilegeService,
                                          UserService userService,
                                          EntityManager entityManager,
                                          BaseMovementMapper movementMapper,
                                          SerialNumberMovementService serialNumberMovementService,
                                          SizeMovementService sizeMovementService,
                                          ColorMovementService colorMovementService,
                                          DocumentNumberService documentNumberService,
                                          BaseMovementUpdateService baseMovementUpdater) {
        super(warehouseRepository, privilegeService, userService);
        this.entityManager = entityManager;
        this.movementMapper = movementMapper;
        this.serialNumberMovementService = serialNumberMovementService;
        this.sizeMovementService = sizeMovementService;
        this.colorMovementService = colorMovementService;
        this.documentNumberService = documentNumberService;
        this.baseMovementUpdater = baseMovementUpdater;
    }


    /**
     * 📦 Retrieves all stock movements of type WAREHOUSE_ENTRY_VOUCHER.
     * 🧩 Combines document security, custom filter, and document type filter
     * to build a secured Specification, then maps entities to DTOs.
     */
    @Transactional(readOnly = true)
    public Page<StockMovementListDto> getAll(Specification<StockMovement> filter, Pageable pageable) {

        // 🔒 Build secured specification (document security + user filters + document type)
        Specification<StockMovement> spec = Specification
                .where(documentSecurity(StockMovement.class))
                .and(filter)
                .and((root, query, cb) ->
                        cb.equal(root.get("documentType"), StockDocumentType.WAREHOUSE_EXIT_VOUCHER)
                );

        // 📄 Fetch paginated StockMovement entities from database
        Page<StockMovement> movementsPage = findAllSecuredPage(spec, pageable);

        // 🧭 Map each StockMovement → StockMovementListDto
        List<StockMovementListDto> mappedList = movementsPage.getContent().stream()
                .map(this::toWarehouseConsumableExitReadDto)
                .toList();

        // 📑 Return mapped DTOs as a paginated result
        return new PageImpl<>(mappedList, pageable, movementsPage.getTotalElements());
    }


    @Transactional(readOnly = true)
    public WarehouseConsumableExitReadDto findDtoById(UUID id) {
        StockMovement movement = repository
                .findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.WAREHOUSE_EXIT_VOUCHER)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));
        // ✅ Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);
        // ✅ Map line details
        List<WarehouseConsumableExitDetailsReadDto> mappedDetails = movement.getLines().stream()
                .map(line -> {
                    // 🧱 Map associated colors, sizes, and serial numbers
                    List<NamedRef> colors = BaseMovementService.mapColorsToNamedRefs(line);
                    List<NamedRef> sizes = BaseMovementService.mapSizesToNamedRefs(line);
                    List<NamedRef> serials = BaseMovementService.mapSerialNumbersToNamedRefs(line);

                    return WarehouseConsumableExitDetailsReadDto.fromEntity(line, colors, sizes, serials);
                })
                .toList();
        // ✅ Build the final DTO
        return WarehouseConsumableExitReadDto.fromEntity(movement, mappedDetails, totalAmount, totalQuantity);
    }

    /**
     * 🔹 Shared private helper: Converts a {@link StockMovement} entity → {@link StockMovementListDto}.
     * ⚙️ This method:
     * - Maps all movement lines into readable detail DTOs.
     * - Aggregates total quantity and total amount for the movement.
     * - Builds a summarized StockMovementListDto for list views or reports.
     *
     * @param movement 📦 The StockMovement entity to be converted
     *
     * @return 🧾 A summarized {@link StockMovementListDto} containing totals and key fields
     */
    private StockMovementListDto toWarehouseConsumableExitReadDto(StockMovement movement) {
        // ⚖️ Calculate total quantity of all lines
        // ✅ Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);
        // 🧠 Build and return DTO with aggregated totals
        return StockMovementListDto.fromEntity(movement, totalQuantity, totalAmount);
    }

    /**
     * Creates warehouse receipt entries based on the provided DTO.
     * Each detail in the DTO results in a separate StockMovement record.
     *
     * @param dto The WarehouseReceiptCreteDto containing receipt details.
     */
    @Transactional
    public DocumentResponseDto create(WarehouseConsumableExitCreateDto dto) {
        //next Doc№
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);
        //Entity
        StockMovement movement = WarehouseConsumableExitCreateDto.toEntity(dto, movementMapper, nextDocNumber);
        // 🧾 Document Metadata
        movement.setDocumentType(StockDocumentType.WAREHOUSE_EXIT_VOUCHER);
        // 🔗 Lines
        movement.setLines(buildStockLines(dto, movement));
        // ▶️ Save
        StockMovement saved = repository.save(movement);
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }


    /**
     * Updates an existing warehouse entry stock movement based on the provided update DTO.
     *
     * @param docId     The UUID of the stock movement to update.
     * @param updateDto The WarehouseEntryUpdateDto containing the updated fields and line details.
     * @return A DocumentResponseDto containing the ID, document serial, and document number of the updated stock movement.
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
        if(updateDto.details() != null && !updateDto.details().isEmpty()){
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

    private void addNewLine(StockMovement movement, WarehouseEntryDetailsUpdateDto dto) {
        StockMovementLine movementLine = new StockMovementLine();
        movementLine.setStockMovement(movement);
        baseMovementUpdater.updateBaseLineFields(movementLine, dto);
        applyReferenceIfPresent(dto.toWarehouseId(), Warehouse.class, movementLine::setToWarehouse);
        movementLine.setTransactionType(StockTransactionType.STOCK_OPENING_BALANCE);
        movementLine.setMovementType(StockMovementType.INBOUND);
        movementLine.setDocumentType(StockDocumentType.WAREHOUSE_ENTRY_VOUCHER);
        movement.getLines().add(movementLine);
    }

    private void updateLineOperation(StockMovement movement, WarehouseEntryDetailsUpdateDto dto) {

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

    /// 🧩 Helper to apply reference if JsonNullable is present
    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    /// 🏗️ Build StockMovement Entity from DTO
    private List<StockMovementLine> buildStockLines(WarehouseConsumableExitCreateDto dto, StockMovement entity) {
        return dto.details().stream()
                .map(detail -> {
                    // Main Details
                    StockMovementLine line = WarehouseConsumableExitDetailsCreateDto.toEntity(detail, entity, movementMapper);
                    //🧱 References
                    line.setStock(ref(Stock.class, detail.productId()));
                    line.setExpense(ref(Expense.class, detail.expenseId()));
                    line.setBatch(ref(Batch.class, detail.batchId()));
                    line.setProject(ref(Project.class, detail.projectId()));
                    line.setResponsibilityCenter(ref(ResponsibilityCenter.class, detail.responsibilityCenterId()));
                    line.setUnit(ref(StockUnit.class, detail.stockUnitId()));
                    line.setFromWarehouse(ref(Warehouse.class, detail.fromWarehouseId()));
                    line.setMovementType(StockMovementType.OUTBOUND);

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
                })
                .toList();
    }

    /// 🏗️ Helper to get entity reference by ID
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }


}
