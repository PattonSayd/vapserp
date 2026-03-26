package vasp.backend.service.purchasing;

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
import vasp.backend.dto.purchasing.returnRequest.*;
import vasp.backend.entities.Currency;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.User;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.purchasing.*;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.PurchaseReturnRequestRepository;
import vasp.backend.service.movement.color.ColorMovementService;
import vasp.backend.service.movement.size.SizeMovementService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.List;
import java.util.Objects;
import java.util.UUID;
import java.util.function.Consumer;

@Service
public class PurchaseReturnRequestService extends BaseService<PurchaseReturnRequest, PurchaseReturnRequestRepository> {
    private static final String businessOperation = ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT.name();

    private final EntityManager entityManager;
    private final DocumentNumberService documentNumberService;

    public PurchaseReturnRequestService(
            PurchaseReturnRequestRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager,
            DocumentNumberService documentNumberService) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.documentNumberService = documentNumberService;
    }

    @Transactional(readOnly = true)
    public Page<PurchaseReturnRequestListDto> getAll(Specification<PurchaseReturnRequest> specification, Pageable pageable) {
        Specification<PurchaseReturnRequest> spec =
                Specification.where(documentSecurity(PurchaseReturnRequest.class))
                        .and(specification);

        return findAllSecuredPage(spec, pageable).map(m -> {
            double totalQuantity = m.getLines().stream()
                    .mapToDouble(line -> line.getQuantity() != null ? line.getQuantity() : 0.0)
                    .sum();

            double totalSubTotal = m.getLines().stream()
                    .mapToDouble(line -> line.getSubTotal() != null ? line.getSubTotal() : 0.0)
                    .sum();

            double totalTotal = m.getLines().stream()
                    .mapToDouble(line -> line.getTotal() != null ? line.getTotal() : 0.0)
                    .sum();


            return PurchaseReturnRequestListDto.fromEntity(m, totalQuantity, totalSubTotal, totalTotal);
        });
    }

    @Transactional(readOnly = true)
    public PurchaseReturnRequestDto findDtoById(UUID id) {
        PurchaseReturnRequest order = repository
                .findById(id)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));
        // ✅ Precompute totals efficiently
        double total = order.getLines().stream()
                .mapToDouble(PurchaseReturnRequestLine::getTotal)
                .sum();

        double subTotal = order.getLines().stream()
                .mapToDouble(PurchaseReturnRequestLine::getSubTotal)
                .sum();

        double totalQty = order.getLines().stream()
                .mapToDouble(PurchaseReturnRequestLine::getQuantity)
                .sum();

        // ✅ Map line details
        List<PurchaseReturnRequestLineDto> mappedDetails = order.getLines().stream()
                .map(line -> {

                    List<NamedRef> colors = line.getColors().stream()
                            .map(c -> c.getColor() == null ? null :
                                    new NamedRef(c.getColor().getId(), c.getColor().getName()))
                            .filter(Objects::nonNull)
                            .toList();

                    List<NamedRef> sizes = line.getSizes().stream()
                            .map(s -> s.getSize() == null ? null :
                                    new NamedRef(s.getSize().getId(), s.getSize().getName()))
                            .filter(Objects::nonNull)
                            .toList();

                    return PurchaseReturnRequestLineDto.fromEntity(line);
                })
                .toList();
        // ✅ Build the final DTO
        return PurchaseReturnRequestDto.fromEntity(order, mappedDetails);
    }

    @Transactional
    public DocumentResponseDto save(PurchaseReturnRequestCreateDto dto) {
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);


        PurchaseReturnRequest order = PurchaseReturnRequestCreateDto.toEntity(dto);
        order.setDocumentNumber(nextDocNumber);
        //refs
        order.setSupplier(ref(Customer.class, dto.supplierId()));
        order.setWarehouse(ref(Warehouse.class, dto.warehouseId()));

        order.setLines(buildLines(dto, order));

        PurchaseReturnRequest saved = repository.save(order);

        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    private List<PurchaseReturnRequestLine> buildLines(PurchaseReturnRequestCreateDto dto, PurchaseReturnRequest order) {
        return dto.lines().stream()
                .map(detail -> {
                    //Main Details
                    PurchaseReturnRequestLine line = PurchaseReturnRequestLineCreateDto.toEntity(detail);
                    // 🧱 References
                    line.setPurchaseReturnRequest(order);
                    line.setProduct(ref(Stock.class, detail.productId()));
                    line.setQuantity(detail.quantity());
                    line.setUnit(ref(StockUnit.class, detail.unitId()));
                    line.setUnitPrice(detail.unitPrice());
                    line.setSubTotal(detail.quantity() * detail.unitPrice());
                    line.setTotal(detail.quantity() * detail.unitPrice());

                    line.setPriceType(ref(PriceType.class, detail.priceTypeId()));
                    line.setCurrency(ref(Currency.class, detail.currencyId()));
                    line.setResponsibilityCenter(ref(ResponsibilityCenter.class, detail.responsibilityCenterId()));
                    line.setProject(ref(Project.class, detail.projectId()));
                    line.setBatch(ref(Batch.class, detail.batchId()));
                    line.setResponsiblePerson(ref(Employee.class, detail.responsiblePersonId()));
                    line.setApproverUser(ref(User.class, detail.approverUserId()));

                    if (line.getIsClosedFlag()) {
                        line.setClosingReason(ref(ClosingReason.class, detail.closingReasonId()));
                    }

//                    if (detail.sizes() != null && !detail.sizes().isEmpty()) {
//                        List<SizeMovement> sizes = sizeMovementService.buildAndValidate(detail.sizes(), line);
//                        line.setSizes(sizes);
//                    }
//                    // Color
//                    if (detail.colors() != null && !detail.colors().isEmpty()) {
//                        List<ColorMovement> colors = colorMovementService.buildAndValidate(detail.colors(), line);
//                        line.setColors(colors);
//                    }
                    return line;
                }).toList();
    }

    @Transactional
    public void update(UUID id, PurchaseReturnRequestUpdateDto updateDto) {
        PurchaseReturnRequest current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("PurchaseReturnRequest not found: " + id));

        JsonNullableUtils.changeIfPresent(updateDto.date(), current::setDate);
        JsonNullableUtils.changeIfPresent(updateDto.deliveryDate(), current::setDeliveryDate);
        JsonNullableUtils.changeIfPresent(updateDto.documentSerial(), current::setDocumentSerial);
        JsonNullableUtils.changeIfPresent(updateDto.externalDocNo(), current::setExternalDocNo);
        JsonNullableUtils.changeIfPresent(updateDto.externalDocDate(), current::setExternalDocDate);
        JsonNullableUtils.changeIfPresent(updateDto.supplierId(), v -> current.setSupplier(ref(Customer.class, v)));
        JsonNullableUtils.changeIfPresent(updateDto.warehouseId(), v -> current.setWarehouse(ref(Warehouse.class, v)));

        if (updateDto.details() != null && !updateDto.details().isEmpty()) {
            mapLines(updateDto.details(), current);
        }

        repository.save(current);
    }

    private void mapLines(@Valid List<JsonPatchRequest<PurchaseReturnRequestLineUpdateDto>> details, PurchaseReturnRequest current) {
        for (var lp : details) {
            var dto = lp.getValue();
            var operation = lp.getOperation();

            if (operation == JsonPatchRequest.Operation.REMOVE) {
                if (dto.id() != null && dto.id().get() != null) {
                    // Mark for removal (avoid ConcurrentModificationException)
                    current.getLines().removeIf(u -> u.getId().equals(dto.id().get()));
                }
            } else {
                PurchaseReturnRequestLine orderLine = new PurchaseReturnRequestLine();

                applyReferenceIfPresent(dto.productId(), Stock.class, orderLine::setProduct);
                applyReferenceIfPresent(dto.unitId(), StockUnit.class, orderLine::setUnit);
                applyReferenceIfPresent(dto.closingReasonId(), ClosingReason.class, orderLine::setClosingReason);
                applyReferenceIfPresent(dto.projectId(), Project.class, orderLine::setProject);
                applyReferenceIfPresent(dto.responsibilityCenterId(), ResponsibilityCenter.class, orderLine::setResponsibilityCenter);
                applyReferenceIfPresent(dto.priceTypeId(), PriceType.class, orderLine::setPriceType);
                applyReferenceIfPresent(dto.currencyId(), Currency.class, orderLine::setCurrency);
                applyReferenceIfPresent(dto.batchId(), Batch.class, orderLine::setBatch);
                applyReferenceIfPresent(dto.responsiblePersonId(), Employee.class, orderLine::setResponsiblePerson);
                applyReferenceIfPresent(dto.approverUserId(), User.class, orderLine::setApproverUser);
                applyReferenceIfPresent(dto.closingReasonId(), ClosingReason.class, orderLine::setClosingReason);

                JsonNullableUtils.changeIfPresent(dto.quantity(), orderLine::setQuantity);
                JsonNullableUtils.changeIfPresent(dto.unitPrice(), orderLine::setUnitPrice);
                JsonNullableUtils.changeIfPresent(dto.subTotal(), orderLine::setSubTotal);
                JsonNullableUtils.changeIfPresent(dto.discountAmount(), orderLine::setDiscountAmount);
                JsonNullableUtils.changeIfPresent(dto.expenseAmount(), orderLine::setExpenseAmount);
                JsonNullableUtils.changeIfPresent(dto.total(), orderLine::setTotal);
                JsonNullableUtils.changeIfPresent(dto.returnedQuantity(), orderLine::setReturnedQuantity);
                JsonNullableUtils.changeIfPresent(dto.description(), orderLine::setDescription);
                JsonNullableUtils.changeIfPresent(dto.exchangeRate(), orderLine::setExchangeRate);
                JsonNullableUtils.changeIfPresent(dto.isClosedFlag(), orderLine::setIsClosedFlag);

               /* if (dto.sizes() != null && !dto.sizes().isEmpty()) {
                    // cast to match movement service API
                    List<SizeMovement> sizes = sizeMovementService.buildAndValidate(dto.sizes(), (PurchaseReturnRequestLine) (Object) orderLine);
                    orderLine.setSizes(sizes);
                }
                if (dto.colors() != null && !dto.colors().isEmpty()) {
                    List<ColorMovement> colors = colorMovementService.buildAndValidate(dto.colors(), (PurchaseReturnRequestLine) (Object) orderLine);
                    orderLine.setColors(colors);
                }*/

                orderLine.setPurchaseReturnRequest(current);
            }
        }
    }

    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID id) {
        return repository.existsById(id);
    }
}
