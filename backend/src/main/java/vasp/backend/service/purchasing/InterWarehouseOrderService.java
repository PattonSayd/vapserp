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
import vasp.backend.dto.purchasing.interWarehouseOrder.*;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.purchasing.ClosingReason;
import vasp.backend.entities.purchasing.InterWarehouseOrder;
import vasp.backend.entities.purchasing.InterWarehouseOrderLine;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.InterWarehouseOrderRepository;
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
public class InterWarehouseOrderService extends BaseService<InterWarehouseOrder, InterWarehouseOrderRepository> {

    private static final String businessOperation = ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT.name();

    private final EntityManager entityManager;
    private final DocumentNumberService documentNumberService;

    public InterWarehouseOrderService(
            InterWarehouseOrderRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager, SizeMovementService sizeMovementService, ColorMovementService colorMovementService,
            DocumentNumberService documentNumberService) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.documentNumberService = documentNumberService;
    }

    @Transactional(readOnly = true)
    public Page<InterWarehouseOrderListDto> getAll(Specification<InterWarehouseOrder> specification, Pageable pageable) {
        Specification<InterWarehouseOrder> spec =
                Specification.where(documentSecurity(InterWarehouseOrder.class))
                        .and(specification);

        Page<InterWarehouseOrderListDto> result = findAllSecuredPage(spec, pageable).map(m -> {
            double totalQuantity = m.getLines().stream()
                    .mapToDouble(line -> line.getQuantity() != null ? line.getQuantity() : 0.0)
                    .sum();

            double totalAmount = m.getLines().stream()
                    .mapToDouble(line -> line.getAmount() != null ? line.getAmount() : 0.0)
                    .sum();

            return InterWarehouseOrderListDto.fromEntity(m, totalAmount, totalQuantity);
        });

        return result;
    }

    @Transactional(readOnly = true)
    public InterWarehouseOrderDto findDtoById(UUID id) {
        InterWarehouseOrder order = repository
                .findById(id)
                .orElseThrow(() -> new NotFoundException("Document with id " + id + " not found"));
        // ✅ Precompute totals efficiently
        double totalAmount = order.getLines().stream()
                .mapToDouble(InterWarehouseOrderLine::getAmount)
                .sum();

        double totalQty = order.getLines().stream()
                .mapToDouble(InterWarehouseOrderLine::getQuantity)
                .sum();

        // ✅ Map line details
        List<InterWarehouseOrderLineDto> mappedDetails = order.getLines().stream()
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

                    return InterWarehouseOrderLineDto.fromEntity(line, colors, sizes);
                })
                .toList();
        // ✅ Build the final DTO
        return InterWarehouseOrderDto.fromEntity(order, mappedDetails);
    }

    @Transactional
    public DocumentResponseDto save(InterWarehouseOrderCreateDto dto) {
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);


        InterWarehouseOrder order = InterWarehouseOrderCreateDto.toEntity(dto);
        order.setDocumentNumber(nextDocNumber);

        order.setLines(buildLines(dto, order));

        InterWarehouseOrder saved = repository.save(order);
        return new DocumentResponseDto(saved.getId(), saved.getDocumentSerial(), saved.getDocumentNumber());
    }

    private List<InterWarehouseOrderLine> buildLines(InterWarehouseOrderCreateDto dto, InterWarehouseOrder order) {
        return dto.lines().stream()
                .map(detail -> {
                    //Main Details
                    InterWarehouseOrderLine line = InterWarehouseOrderLineCreateDto.toEntity(detail);
                    // 🧱 References
                    line.setInterWarehouseOrder(order);
                    line.setLineNo(detail.lineNo());
                    line.setProduct(ref(Stock.class, detail.productId()));
                    line.setQuantity(detail.quantity());
                    line.setUnit(ref(StockUnit.class, detail.unitId()));
                    line.setUnitPrice(detail.unitPrice());
                    line.setAmount(detail.quantity() * detail.unitPrice());
                    line.setDeliveredQuantity(detail.deliveredQuantity());
                    line.setDescription(detail.description());
                    line.setPurchaseRequest(ref(PurchaseRequest.class, detail.purchaseRequestId()));
                    line.setIsClosed(detail.isClosed());
                    if (detail.isClosed()) {
                        line.setClosingReason(ref(ClosingReason.class, detail.closingReasonId()));
                    }

                    line.setProject(ref(Project.class, detail.projectId()));
                    line.setResponsibilityCenter(ref(ResponsibilityCenter.class, detail.responsibilityCenterId()));

                   /* // Sizes
                    if (detail.sizes() != null && !detail.sizes().isEmpty()) {
                        List<SizeMovement> sizes = sizeMovementService.buildAndValidate(detail.sizes(), line);
                        line.setSizes(sizes);
                    }
                    // Color
                    if (detail.colors() != null && !detail.colors().isEmpty()) {
                        List<ColorMovement> colors = colorMovementService.buildAndValidate(detail.colors(), line);
                        line.setColors(colors);
                    }*/
                    return line;
                }).toList();
    }

    @Transactional
    public void update(UUID id, InterWarehouseOrderUpdateDto updateDto) {
        InterWarehouseOrder current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("InterWarehouseOrder not found: " + id));

        JsonNullableUtils.changeIfPresent(updateDto.date(), current::setDate);
        JsonNullableUtils.changeIfPresent(updateDto.deliveryDate(), current::setDeliveryDate);
        JsonNullableUtils.changeIfPresent(updateDto.documentSerial(), current::setDocumentSerial);
        JsonNullableUtils.changeIfPresent(updateDto.externalDocNo(), current::setExternalDocNo);
        JsonNullableUtils.changeIfPresent(updateDto.externalDocDate(), current::setExternalDocDate);
        JsonNullableUtils.changeIfPresent(updateDto.fromWarehouseId(), v -> current.setFromWarehouse(ref(Warehouse.class, v)));
        JsonNullableUtils.changeIfPresent(updateDto.toWarehouseId(), v -> current.setToWarehouse(ref(Warehouse.class, v)));

        if (updateDto.details() != null && !updateDto.details().isEmpty()) {
            mapLines(updateDto.details(), current);
        }

        repository.save(current);
    }

    private void mapLines(@Valid List<JsonPatchRequest<InterWarehouseOrderLineUpdateDto>> details, InterWarehouseOrder current) {
        for (var lp : details) {
            var dto = lp.getValue();
            var operation = lp.getOperation();

            if (operation == JsonPatchRequest.Operation.REMOVE) {
                if (dto.id() != null && dto.id().get() != null) {
                    // Mark for removal (avoid ConcurrentModificationException)
                    current.getLines().removeIf(u -> u.getId().equals(dto.id().get()));
                }
            } else {
                InterWarehouseOrderLine orderLine = new InterWarehouseOrderLine();

                JsonNullableUtils.changeIfPresent(dto.lineNo(), orderLine::setLineNo);

                applyReferenceIfPresent(dto.productId(), Stock.class, orderLine::setProduct);
                applyReferenceIfPresent(dto.unitId(), StockUnit.class, orderLine::setUnit);
                applyReferenceIfPresent(dto.purchaseRequestId(), PurchaseRequest.class, orderLine::setPurchaseRequest);
                applyReferenceIfPresent(dto.closingReasonId(), ClosingReason.class, orderLine::setClosingReason);
                applyReferenceIfPresent(dto.projectId(), Project.class, orderLine::setProject);
                applyReferenceIfPresent(dto.responsibilityCenterId(), ResponsibilityCenter.class, orderLine::setResponsibilityCenter);

                JsonNullableUtils.changeIfPresent(dto.quantity(), orderLine::setQuantity);
                JsonNullableUtils.changeIfPresent(dto.unitPrice(), orderLine::setUnitPrice);
                JsonNullableUtils.changeIfPresent(dto.amount(), orderLine::setAmount);
                JsonNullableUtils.changeIfPresent(dto.deliveredQuantity(), orderLine::setDeliveredQuantity);
                JsonNullableUtils.changeIfPresent(dto.description(), orderLine::setDescription);
                JsonNullableUtils.changeIfPresent(dto.isClosed(), orderLine::setIsClosed);

               /* if (dto.sizes() != null && !dto.sizes().isEmpty()) {
                    // cast to match movement service API
                    List<SizeMovement> sizes = sizeMovementService.buildAndValidate(dto.sizes(), (InterWarehouseOrderLine) (Object) orderLine);
                    orderLine.setSizes(sizes);
                }
                if (dto.colors() != null && !dto.colors().isEmpty()) {
                    List<ColorMovement> colors = colorMovementService.buildAndValidate(dto.colors(), (InterWarehouseOrderLine) (Object) orderLine);
                    orderLine.setColors(colors);
                }*/

                orderLine.setInterWarehouseOrder(current);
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