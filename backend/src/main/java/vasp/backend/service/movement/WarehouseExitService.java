package vasp.backend.service.movement;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.common.StockMovementListDto;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitCreateDto;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitDetailsCreateDto;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitDetailsReadDto;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitReadDto;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.movement.StockMovementRepository;
import vasp.backend.service.movement.color.ColorMovementService;
import vasp.backend.service.movement.common.BaseMovementService;
import vasp.backend.service.movement.serialNumber.SerialNumberMovementService;
import vasp.backend.service.movement.size.SizeMovementService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Service
public class WarehouseExitService extends BaseService<StockMovement, StockMovementRepository> {

    //Business Operation
    private static final String businessOperation = ModuleItemEnum.TRANSFER_EXIT_WAREHOUSE_DOCUMENT.name();
    //Entity Manager
    private final EntityManager entityManager;
    private final SerialNumberMovementService serialNumberMovementService;
    private final SizeMovementService sizeMovementService;
    private final ColorMovementService colorMovementService;
    private final BaseMovementMapper baseMovementMapper;
    private final DocumentNumberService documentNumberService;

    public WarehouseExitService(StockMovementRepository warehouseRepository,
                                PrivilegeService privilegeService,
                                UserService userService,
                                EntityManager entityManager,
                                SerialNumberMovementService serialNumberMovementService,
                                SizeMovementService sizeMovementService,
                                ColorMovementService colorMovementService,
                                BaseMovementMapper baseMovementMapper,
                                DocumentNumberService documentNumberService) {
        super(warehouseRepository, privilegeService, userService);
        this.entityManager = entityManager;
        this.serialNumberMovementService = serialNumberMovementService;
        this.sizeMovementService = sizeMovementService;
        this.colorMovementService = colorMovementService;
        this.baseMovementMapper = baseMovementMapper;
        this.documentNumberService = documentNumberService;
    }

    /**
     * Retrieves a paginated list of Warehouse Exit documents based on the provided filter and pagination settings.
     *
     * @param filter   The specification filter to apply.
     * @param pageable The pagination information.
     *
     * @return A paginated list of StockMovementListDto representing the Warehouse Exit documents.
     */
    @Transactional(readOnly = true)
    public Page<StockMovementListDto> getAll(Specification<StockMovement> filter, Pageable pageable) {

        Specification<StockMovement> spec = Specification
                .where(documentSecurity(StockMovement.class))
                .and(filter)
                .and((root, query, cb) ->
                        cb.equal(root.get("documentType"), StockDocumentType.WAREHOUSE_EXIT_VOUCHER)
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
     * Retrieves a Warehouse Exit document by its ID and maps it to a DTO.
     *
     * @param id The UUID of the Warehouse Exit document.
     *
     * @return A WarehouseExitReadDto representing the document.
     *
     * @throws NotFoundException if the document with the specified ID does not exist.
     */
    @Transactional(readOnly = true)
    public WarehouseExitReadDto findDtoById(UUID id) {
        StockMovement movement = repository
                .findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.WAREHOUSE_EXIT_VOUCHER)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));
        // ✅ Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

        // ✅ Map line details
        List<WarehouseExitDetailsReadDto> mappedDetails = movement.getLines().stream()
                .map(line -> {
                    // 🧱 Map associated colors, sizes, and serial numbers
                    List<NamedRef> colors = BaseMovementService.mapColorsToNamedRefs(line);
                    List<NamedRef> sizes = BaseMovementService.mapSizesToNamedRefs(line);
                    List<NamedRef> serials = BaseMovementService.mapSerialNumbersToNamedRefs(line);
                    // ✅ Build detail DTO
                    return WarehouseExitDetailsReadDto.fromEntity(line, colors, sizes, serials);
                })
                .toList();
        // ✅ Build the final DTO
        return WarehouseExitReadDto.fromEntity(movement, mappedDetails, totalAmount, totalQuantity);
    }

    /**
     * Maps a StockMovement entity to a StockMovementListDto for Warehouse Receipt.
     *
     * @param movement The StockMovement entity to map.
     *
     * @return The corresponding StockMovementListDto.
     */
    private StockMovementListDto toWarehouseReceiptReadDto(StockMovement movement) {
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

        return StockMovementListDto.fromEntity(movement, totalQuantity, totalAmount);
    }

    /**
     * Creates warehouse receipt entries based on the provided DTO.
     * Each detail in the DTO results in a separate StockMovement record.
     *
     * @param dto The WarehouseReceiptCreteDto containing receipt details.
     */
    @Transactional
    public DocumentResponseDto createWarehouseReceipt(WarehouseExitCreateDto dto) {
        // 📄 Generate Next Document Number
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);

        // 🏗️ Build Stock Movement Entity
        StockMovement movement = WarehouseExitCreateDto.toEntity(dto, baseMovementMapper, nextDocNumber);
        // 🧾 Document Metadata
        movement.setDocumentType(StockDocumentType.WAREHOUSE_EXIT_VOUCHER);
        // 🧾 Build Stock Movement Lines
        movement.setLines(buildStockLines(dto, movement));
        // 💾 Save Entity
        StockMovement saved = repository.save(movement);
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    /**
     * Builds stock movement lines from the provided WarehouseExitCreateDto.
     *
     * @param dto      The WarehouseExitCreateDto containing line details.
     * @param movement The parent StockMovement entity.
     *
     * @return A list of StockMovementLine entities.
     */
    private List<StockMovementLine> buildStockLines(WarehouseExitCreateDto dto, StockMovement movement) {
        return dto.details().stream()
                .map(detail -> {
                    // Main Details
                    StockMovementLine line = WarehouseExitDetailsCreateDto.toEntity(detail, movement, baseMovementMapper);
                    //🧱 References
                    line.setStock(ref(Stock.class, detail.productId()));
                    line.setProject(ref(Project.class, detail.projectId()));
                    line.setResponsibilityCenter(ref(ResponsibilityCenter.class, detail.responsibilityCenterId()));
                    line.setUnit(ref(StockUnit.class, detail.stockUnitId()));
                    line.setFromWarehouse(ref(Warehouse.class, detail.fromWarehouseId()));

                    if (detail.batchId() != null) {
                        line.setBatch(ref(Batch.class, detail.batchId()));
                    }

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
