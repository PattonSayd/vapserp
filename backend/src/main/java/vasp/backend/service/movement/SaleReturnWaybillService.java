package vasp.backend.service.movement;

import jakarta.persistence.EntityManager;
import jakarta.validation.Valid;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.saleReturnWaybill.*;
import vasp.backend.entities.Currency;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.tax.Tax;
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
public class SaleReturnWaybillService extends BaseService<StockMovement, StockMovementRepository> {
    // Business Operation Identifier
    private static final String businessOperation = ModuleItemEnum.SALE_RETURN_WAYBILL.name();
    private final EntityManager entityManager;
    private final SerialNumberMovementService serialNumberMovementService;
    private final SizeMovementService sizeMovementService;
    private final ColorMovementService colorMovementService;
    private final BaseMovementMapper baseMovementMapper;
    private final DocumentNumberService documentNumberService;

    public SaleReturnWaybillService(StockMovementRepository repository,
                                    PrivilegeService privilegeService,
                                    UserService userService,
                                    EntityManager entityManager,
                                    SerialNumberMovementService serialNumberMovementService,
                                    SizeMovementService sizeMovementService,
                                    ColorMovementService colorMovementService,
                                    BaseMovementMapper baseMovementMapper, DocumentNumberService documentNumberService) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.serialNumberMovementService = serialNumberMovementService;
        this.sizeMovementService = sizeMovementService;
        this.colorMovementService = colorMovementService;
        this.baseMovementMapper = baseMovementMapper;
        this.documentNumberService = documentNumberService;
    }

    @Transactional(readOnly = true)
    public Page<SaleReturnWaybillListDto> getAll(Specification<StockMovement> filter, Pageable pageable) {
        //:User Permission and Filtering
        Specification<StockMovement> spec =
                Specification.where(documentSecurity(StockMovement.class))
                        .and(filter)
                        .and((root,
                              query, cb) -> cb.equal(root.get("documentType"),
                                StockDocumentType.GOODS_RECEIPT_NOTE))
                        .and((root,
                              query, cb) -> cb.equal(root.get("isReturn"),
                                true));

        return findAllSecuredPage(spec, pageable).map(movement -> {
            // ✅ Precompute totals efficiently
            BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);
            // 💰 Calculate total net amount of all lines
            BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);
            // ✅ Build the final DTO
            return SaleReturnWaybillListDto.fromEntity(movement, totalAmount, totalQuantity);
        });
    }

    /**
     * Retrieves a Sale Return Waybill DTO by its ID.
     *
     * @param id The UUID of the Sale Return Waybill.
     * @return The SaleReturnWaybillDto corresponding to the provided ID.
     * @throws NotFoundException if no document is found with the given ID.
     */
    @Transactional(readOnly = true)
    public SaleReturnWaybillDto findDtoById(UUID id) {
        StockMovement movement = repository
                .findByIdAndDocumentTypeOrderByCreatedAtDesc(id, StockDocumentType.GOODS_RECEIPT_NOTE)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));
        // Precompute totals efficiently
        BigDecimal totalQuantity = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getQuantity);

        // 💰 Calculate total net amount of all lines
        BigDecimal totalAmount = BaseMovementService.calculateTotal(movement.getLines(), StockMovementLine::getNetAmount);

        // ✅ Map line details
        List<SaleReturnWaybillDetailsDto> mappedDetails = movement.getLines().stream()
                .map(line -> {
                    // 🧱 Map associated colors, sizes, and serial numbers
                    List<NamedRef> colors = BaseMovementService.mapColorsToNamedRefs(line);
                    List<NamedRef> sizes = BaseMovementService.mapSizesToNamedRefs(line);
                    List<NamedRef> serials = BaseMovementService.mapSerialNumbersToNamedRefs(line);

                    return SaleReturnWaybillDetailsDto.fromEntity(line, colors, sizes, serials);
                })
                .toList();
        // ✅ Build the final DTO
        return SaleReturnWaybillDto.fromEntity(movement, mappedDetails, totalAmount, totalQuantity);
    }

    /**
     * Creates a new Sale Return Waybill document based on the provided DTO.
     *
     * @param dto The SaleReturnWaybillCreateDto containing the details for the new document.
     * @return A DocumentResponseDto containing the ID, serial, and number of the created document.
     */
    @Transactional
    public DocumentResponseDto createSaleReturnWaybill(@Valid SaleReturnWaybillCreateDto dto) {

        // 📄 Generate the next document number
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);
        // 🏗️ Build StockMovement Entity
        StockMovement movement = SaleReturnWaybillCreateDto.toEntity(dto, baseMovementMapper, nextDocNumber);
        // 🧾 Document Metadata
        movement.setDocumentType(StockDocumentType.GOODS_RECEIPT_NOTE);
        // 🏷️ Return state
        movement.setReturn(true);
        // 🔄 Return Flag
        movement.setAccount(ref(Customer.class, dto.accountId()));
        movement.setBranch(ref(StoreBranch.class, dto.branchId()));
        // 🧾 Build StockMovement Lines
        movement.setLines(buildStockLines(dto, movement));
        // 💾 Save
        StockMovement saved = repository.save(movement);
        // 📄 Return Response DTO
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    /// 🏗️ Build StockMovement Entity from DTO
    private List<StockMovementLine> buildStockLines(SaleReturnWaybillCreateDto dto, StockMovement movement) {

        return dto.details().stream()
                .map(detail -> {
                    //Main Details
                    StockMovementLine line = SaleReturnWaybillDetailsCreateDto.toEntity(detail, movement, baseMovementMapper);
                    // 🧱 References
                    line.setStock(ref(Stock.class, detail.productId()));
                    line.setUnit(ref(StockUnit.class, detail.stockUnitId()));
                    line.setProject(ref(Project.class, detail.projectId()));
                    line.setResponsibilityCenter(ref(ResponsibilityCenter.class, detail.responsibilityCenterId()));
                    line.setToWarehouse(ref(Warehouse.class, detail.toWarehouseId()));
                    line.setVatType(ref(Tax.class, detail.vatTypeId()));
                    line.setExciseTaxType(ref(Tax.class, detail.exciseTaxTypeId()));
                    line.setOmvTaxType(ref(Tax.class, detail.omvTaxTypeId()));
                    line.setPriceType(ref(PriceType.class, detail.priceTypeId()));
                    line.setSalesPerson(ref(Employee.class, detail.salesPersonId()));
                    line.setCurrency(ref(Currency.class, dto.currencyId()));
                    line.setExchangeRate(dto.exchangeRate());
                    line.setTransactionType(dto.stockTransactionType());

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

    /// 🧱 Helper to get entity reference by ID
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

}
