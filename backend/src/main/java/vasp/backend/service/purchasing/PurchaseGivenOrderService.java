package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.*;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.purchasing.givenOrder.PurchaseGivenOrderCreateDetailDto;
import vasp.backend.dto.purchasing.givenOrder.PurchaseGivenOrderCreateDto;
import vasp.backend.dto.purchasing.request.*;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.movement.MovementGroup;
import vasp.backend.entities.purchasing.PurchaseColor;
import vasp.backend.entities.purchasing.PurchaseSize;
import vasp.backend.entities.purchasing.givenOrder.PurchaseGivenOrder;
import vasp.backend.entities.purchasing.givenOrder.PurchaseGivenOrderDetail;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequestLine;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.repositories.MovementGroupRepository;
import vasp.backend.repositories.purchasing.PurchaseGivenOrderRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;
import vasp.backend.validator.Validator;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class PurchaseGivenOrderService extends BaseService<PurchaseGivenOrder, PurchaseGivenOrderRepository> {

    private final EntityManager entityManager;
    private static final String businessOperation = ModuleItemEnum.GIVEN_ORDER.name();

    private final DocumentNumberService documentNumberService;

    public PurchaseGivenOrderService(PurchaseGivenOrderRepository repository,
                                     PrivilegeService privilegeService,
                                     UserService userService,
                                     MovementGroupRepository movementGroupRepository,
                                     EntityManager entityManager,
                                     Validator<PurchaseRequestCreateDto> createValidator,
                                     DocumentNumberService documentNumberService) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.documentNumberService = documentNumberService;
    }

    /**
     * Create Purchase Request
     *
     * @param dto PurchaseRequestCreateDto
     * @return DocumentResponseDto
     */
    @Transactional
    public DocumentResponseDto create(PurchaseGivenOrderCreateDto dto) {

        Customer supplier = entityManager.getReference(Customer.class, dto.supplierId());
        //next Doc№
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);
        //entity creation
        PurchaseGivenOrder entity = PurchaseGivenOrderCreateDto.fromDto(dto,supplier);
        //set generated doc number
        entity.setDocumentNumber(nextDocNumber);
        //map details
        List<PurchaseGivenOrderDetail> mappedDetails = getDocumentLines(dto, entity);
        //set lines
        entity.setLines(mappedDetails);
        //save entity
        repository.save(entity);

        //return
      return new  DocumentResponseDto(entity.getId(),dto.documentSerial(), entity.getDocumentNumber() );
    }

    /** Map Purchase Request Lines
     */
    private List<PurchaseGivenOrderDetail> getDocumentLines(PurchaseGivenOrderCreateDto dto, PurchaseGivenOrder entity) {
        //map details
      return dto.details().stream().map(req->{
                        //dto to entity
                        var line =  PurchaseGivenOrderCreateDetailDto.fromDto(entity,req);
                         //set references
                        line.setWarehouse(ref(Warehouse.class,req.warehouseId() ));
                        //return line
                        return line;
        }).toList();
    }

    /**map colors
     */
    private List<PurchaseColor> purchaseColors(PurchaseRequestLine purchaseRequestLine,List<PartialColorCreateDto> colors) {
        if (colors == null || colors.isEmpty()) return List.of();

        return colors.stream().map(color -> {
            PurchaseColor pc = new PurchaseColor();
            pc.setPurchaseRequestLine(purchaseRequestLine);
            pc.setColor(ref(Color.class, color.id()));
            pc.setQuantity(color.count());
            return pc;
        }).collect(Collectors.toList());
    }

    /**map sizes
     */
    private List<PurchaseSize> purchaseSizes(PurchaseRequestLine purchaseRequestLine,List<PartialSizeCreateDto> colors) {
        if (colors == null || colors.isEmpty()) return List.of();

        return colors.stream().map(color -> {
            PurchaseSize pc = new PurchaseSize();
            pc.setPurchaseRequestLine(purchaseRequestLine);
            pc.setSize(ref(Size.class, color.id()));
            pc.setQuantity(color.count());
            return pc;
        }).collect(Collectors.toList());
    }

    /**
     * Update Purchase Request
     *
     * @param id  UUID of PurchaseRequest
     * @param dto PurchaseRequestUpdateDto
     */
    @Transactional
    public void update(UUID id, PurchaseRequestUpdateDto dto) {
        PurchaseGivenOrder entity = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("PurchaseRequest not found"));

        // basic scalar fields
        JsonNullableUtils.changeIfPresent(dto.date(), entity::setDate);
        JsonNullableUtils.changeIfPresent(dto.documentSerial(), entity::setDocumentSerial);
        JsonNullableUtils.changeIfPresent(dto.externalDocumentNo(), entity::setExternalDocumentNo);
        JsonNullableUtils.changeIfPresent(dto.externalDocumentDate(), entity::setExternalDocumentDate);
        //references
        applyReferenceIfPresent(dto.movementGroup1(), MovementGroup.class, entity::setMovementGroup1);
        applyReferenceIfPresent(dto.movementGroup2(), MovementGroup.class, entity::setMovementGroup2);
        applyReferenceIfPresent(dto.movementGroup3(), MovementGroup.class, entity::setMovementGroup3);
        /* Update lines */
        if(dto.details() != null) {
            for (var item : dto.details()) {
                //TODO: THE REMOVE OPERATION TESTED AND WORKING, NEED TO TEST ADD AND REPLACE
                // Have to check if the user removes last line we have to reuire all document deleting instead
                if(item.getOperation() == JsonPatchRequest.Operation.REMOVE){
                    //check id presence
                    var checkId = JsonNullableUtils.checkIfPresent(item.getValue().id());
                    //id must be provided for delete
                    if(!checkId){
                        throw new ValidationException("Purchase Request Line id must be provided for delete operation");
                    }
                    //remove line
                    entity.getLines().removeIf(r-> r.getId().equals(item.getValue().id().get()));
                }

                if(item.getOperation() == JsonPatchRequest.Operation.ADD || item.getOperation() == JsonPatchRequest.Operation.REPLACE){
                    var detailDto = item.getValue();
                    //update line details
//                     entity.getLines().add(updatePurchaseRequestLine(entity,detailDto));
                }
            }
        }

      //save entity
      repository.save(entity);

    }


    /** Update Purchase Request Line
     * */
//    private PurchaseRequestLine updatePurchaseRequestLine(PurchaseRequest purchaseRequest,PurchaseRequestDetailsUpdateDto detailDto) {
//
//        PurchaseRequestLine lineEntity = new PurchaseRequestLine();
//        lineEntity.setPurchaseRequest(purchaseRequest);
//        // scalar fields
//        JsonNullableUtils.changeIfPresent(detailDto.id(), lineEntity::setId);
//
//        JsonNullableUtils.changeIfPresent(detailDto.deliveryDate(), lineEntity::setDeliveryDate);
//        JsonNullableUtils.changeIfPresent(detailDto.lineNumber(), lineEntity::setLineNumber);
//        JsonNullableUtils.changeIfPresent(detailDto.itemType(), lineEntity::setItemType);
//        JsonNullableUtils.changeIfPresent(detailDto.quantity(), lineEntity::setQuantity);
//        JsonNullableUtils.changeIfPresent(detailDto.deliveredQuantity(), lineEntity::setDeliveredQuantity);
//        JsonNullableUtils.changeIfPresent(detailDto.description(), lineEntity::setDescription);
//        JsonNullableUtils.changeIfPresent(detailDto.isConfirmed(), lineEntity::setIsConfirmed);
//        JsonNullableUtils.changeIfPresent(detailDto.isClosed(), lineEntity::setIsClosed);
//        JsonNullableUtils.changeIfPresent(detailDto.itemId(),  lineEntity::setItem);
//        JsonNullableUtils.changeIfPresent(detailDto.unitId(), lineEntity::setUnit);
//        //references
//        applyReferenceIfPresent(detailDto.warehouseId(), Warehouse.class, lineEntity::setWarehouse);
//        applyReferenceIfPresent(detailDto.responsibilityCenterId(), ResponsibilityCenter.class, lineEntity::setResponsibilityCenterId);
//        applyReferenceIfPresent(detailDto.projectId(), Project.class, lineEntity::setProject);
//        applyReferenceIfPresent(detailDto.batchId(), Batch.class, lineEntity::setBatch);
//        applyReferenceIfPresent(detailDto.requestedBy(), Employee.class, lineEntity::setRequestedBy);
//        applyReferenceIfPresent(detailDto.approverUserId(), User.class, lineEntity::setApproverUser);
//        applyReferenceIfPresent(detailDto.closingReasonId(), ClosingReason.class, lineEntity::setClosingReason);
//
//
//        if (detailDto.colors() != null && !detailDto.colors().isEmpty()) {
//                lineEntity.getColors().clear();
//                List<PurchaseColor> updatedColors = detailDto.colors().stream().map(colorDto -> {
//                    PurchaseColor pc = new PurchaseColor();
//                    pc.setPurchaseRequestLine(lineEntity);
//                    pc.setColor(ref(Color.class, colorDto.id()));
//                    pc.setQuantity(colorDto.count());
//                    return pc;
//                }).toList();
//                lineEntity.getColors().addAll(updatedColors);
//        }
//
//        return lineEntity;
//    }

    /**
     * Get Purchase Request by ID
     *
     * @param id UUID of PurchaseRequest
     * @return PurchaseRequestResponseDto
     */
//    @Transactional(readOnly = true)
//    public PurchaseRequestResponseDto getById(UUID id) {
//        PurchaseGivenOrder entity = repository.findById(id)
//                .orElseThrow(() -> new RuntimeException("PurchaseRequest not found"));
//        //map lines
//        var entityLines =   entity.getLines().stream().map(res->{
//
//                     List<SizeLineResponseDto> sizes = res.getSizes().stream().map(clr->{
//                         return new SizeLineResponseDto(clr.getId(),
//                                 clr.getSize() != null ? new NamedRef(clr.getSize().getId(),clr.getSize().getName()) : null,
//                                 clr.getQuantity());
//                     }).toList();
//
//                    List<ColorLineResponseDto> colors = res.getColors().stream().map(clr->{
//                            return new ColorLineResponseDto(clr.getId(),
//                                    clr.getColor() != null ? new NamedRef(clr.getColor().getId(),clr.getColor().getName()) : null,
//                                    clr.getQuantity());
//                    }).toList();
//            //map to dto
//            return PurchaseGivenOrderDetailsDto.fromEntity(res,sizes,colors);
//
//         }).toList();
//
//        //return
//        return PurchaseRequestResponseDto.fromEntity(entity, entityLines);
//    }
//    /**
//     * Get all Purchase Requests with pagination and filtering
//     *
//     * @param searchSpecification Specification for filtering
//     * @param pageable            Pageable for pagination
//     * @return Page of PurchaseRequestResponseListDto
//     */
//    @Transactional(readOnly = true)
//    public Page<PurchaseRequestResponseListDto> getAll(Specification<PurchaseRequest> searchSpecification, Pageable pageable) {
//        return  findAllSecuredPage(searchSpecification, pageable)
//                .map(PurchaseRequestResponseListDto::fromEntity);
//    }

    /** Helper to apply reference if present */
    private <V, E> void applyReferenceIfPresent(org.openapitools.jackson.nullable.JsonNullable<V> idNullable, Class<E> type, java.util.function.Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }
    /* Helper to get entity reference */
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    /* Check existence by id */
    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
    /* Get business operation */
    @Override
    protected String businessOperation() {
        return businessOperation;
    }

}
