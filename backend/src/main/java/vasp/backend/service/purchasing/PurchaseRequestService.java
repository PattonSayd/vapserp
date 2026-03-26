package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.*;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.purchasing.request.*;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.User;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.purchasing.*;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequestLine;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.repositories.purchasing.PurchaseRequestRepository;
import vasp.backend.repositories.MovementGroupRepository;
import vasp.backend.service.base.ItemResolverService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;
import vasp.backend.validator.Validator;
import vasp.backend.validator.purchasing.purchaseRequest.PurchaseRequestUpdateValidatorImpl;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class PurchaseRequestService extends BaseService<PurchaseRequest, PurchaseRequestRepository> {
    private final MovementGroupRepository movementGroupRepository;
    private final PurchaseRequestUpdateValidatorImpl purchaseRequestUpdateValidator;
    private final EntityManager entityManager;
    private final Validator<PurchaseRequestCreateDto> createValidator;
    private final ItemResolverService itemResolverService;
    private final DocumentNumberService documentNumberService;

    private static final String businessOperation = ModuleItemEnum.PURCHASE_REQUEST.name();

    public PurchaseRequestService(PurchaseRequestRepository repository,
                                  PrivilegeService privilegeService,
                                  UserService userService,
                                  MovementGroupRepository movementGroupRepository,
                                  PurchaseRequestUpdateValidatorImpl purchaseRequestUpdateValidator,
                                  EntityManager entityManager,
                                  Validator<PurchaseRequestCreateDto> createValidator,
                                  DocumentNumberService documentNumberService,
                                  ItemResolverService itemResolverService) {
        super(repository, privilegeService, userService);
        this.movementGroupRepository = movementGroupRepository;
        this.purchaseRequestUpdateValidator = purchaseRequestUpdateValidator;
        this.entityManager = entityManager;
        this.createValidator = createValidator;
        this.documentNumberService = documentNumberService;
        this.itemResolverService = itemResolverService;
    }

    /**
     * Create Purchase Request
     *
     * @param dto PurchaseRequestCreateDto
     * @return DocumentResponseDto
     */
    @Transactional
    public DocumentResponseDto create(PurchaseRequestCreateDto dto) {
        //validate dto
        createValidator.validate(dto);
        //fetch movement groups
        MovementGroup mg1 = dto.movementGroup1() != null ? movementGroupRepository.findById(dto.movementGroup1()).orElseThrow(() -> new NotFoundException("MovementGroup1 not found")) : null;
        MovementGroup mg2 = dto.movementGroup2() != null ? movementGroupRepository.findById(dto.movementGroup2()).orElseThrow(() -> new NotFoundException("MovementGroup2 not found")) : null;
        MovementGroup mg3 = dto.movementGroup3() != null ? movementGroupRepository.findById(dto.movementGroup3()).orElseThrow(() -> new NotFoundException("MovementGroup3 not found")) : null;
        //next Doc№
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);
        //entity creation
        PurchaseRequest entity = PurchaseRequestCreateDto.fromDto(dto, mg1, mg2, mg3);
        //set generated doc number
        entity.setDocumentNumber(nextDocNumber);
        //map details
        List<PurchaseRequestLine> mappedDetails = getPurchaseRequestLines(dto, entity);
        //set lines
        entity.setLines(mappedDetails);
        //save entity
        repository.save(entity);

        //return
      return new  DocumentResponseDto(entity.getId(),dto.documentSerial(), entity.getDocumentNumber() );
    }

    /** Map Purchase Request Lines
     */
    private List<PurchaseRequestLine> getPurchaseRequestLines(PurchaseRequestCreateDto dto, PurchaseRequest entity) {
        //map details
      return dto.details().stream().map(req->{
                        //dto to entity
                        var line =  PurchaseRequestCreateDetailDto.fromDto(entity,req);
                        //get colors
                        line.setColors(purchaseColors(line,req.colors()));
                         //get sizes
                        line.setSizes(purchaseSizes(line,req.sizes()));
                         //set references
                        line.setWarehouse(ref(Warehouse.class,req.warehouseId() ));
                        line.setResponsibilityCenterId(ref(ResponsibilityCenter.class,req.responsibilityCenterId() ));
                        line.setProject(ref(Project.class,req.projectId()));
                        line.setUnit(ref(Unit.class,req.unitId()));
                        line.setRequestedBy(ref(Employee.class,req.requestedBy()));
                        line.setApproverUser(ref(User.class,req.approverUserId()));
                        line.setBatch(ref(Batch.class,req.batchId()));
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
        PurchaseRequest entity = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("PurchaseRequest not found"));

        //validate dto
        purchaseRequestUpdateValidator.validate(dto);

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
                     entity.getLines().add(updatePurchaseRequestLine(entity,detailDto));
                }
            }
        }

      //save entity
      repository.save(entity);

    }


    /** Update Purchase Request Line
     * */
    private PurchaseRequestLine updatePurchaseRequestLine(PurchaseRequest purchaseRequest,PurchaseRequestDetailsUpdateDto detailDto) {

        PurchaseRequestLine lineEntity = new PurchaseRequestLine();
        lineEntity.setPurchaseRequest(purchaseRequest);
        // scalar fields
        JsonNullableUtils.changeIfPresent(detailDto.id(), lineEntity::setId);

        JsonNullableUtils.changeIfPresent(detailDto.deliveryDate(), lineEntity::setDeliveryDate);
        JsonNullableUtils.changeIfPresent(detailDto.lineNumber(), lineEntity::setLineNumber);
        JsonNullableUtils.changeIfPresent(detailDto.itemType(), lineEntity::setItemType);
        JsonNullableUtils.changeIfPresent(detailDto.quantity(), lineEntity::setQuantity);
        JsonNullableUtils.changeIfPresent(detailDto.deliveredQuantity(), lineEntity::setDeliveredQuantity);
        JsonNullableUtils.changeIfPresent(detailDto.description(), lineEntity::setDescription);
        JsonNullableUtils.changeIfPresent(detailDto.isConfirmed(), lineEntity::setIsConfirmed);
        JsonNullableUtils.changeIfPresent(detailDto.isClosed(), lineEntity::setIsClosed);
        JsonNullableUtils.changeIfPresent(detailDto.itemId(),  lineEntity::setItem);
        //references
        applyReferenceIfPresent(detailDto.warehouseId(), Warehouse.class, lineEntity::setWarehouse);
        applyReferenceIfPresent(detailDto.responsibilityCenterId(), ResponsibilityCenter.class, lineEntity::setResponsibilityCenterId);
        applyReferenceIfPresent(detailDto.projectId(), Project.class, lineEntity::setProject);
        applyReferenceIfPresent(detailDto.batchId(), Batch.class, lineEntity::setBatch);
        applyReferenceIfPresent(detailDto.requestedBy(), Employee.class, lineEntity::setRequestedBy);
        applyReferenceIfPresent(detailDto.approverUserId(), User.class, lineEntity::setApproverUser);
        applyReferenceIfPresent(detailDto.closingReasonId(), ClosingReason.class, lineEntity::setClosingReason);
        applyReferenceIfPresent(detailDto.unitId(), Unit.class, lineEntity::setUnit);

        if (detailDto.colors() != null && !detailDto.colors().isEmpty()) {
                lineEntity.getColors().clear();
                List<PurchaseColor> updatedColors = detailDto.colors().stream().map(colorDto -> {
                    PurchaseColor pc = new PurchaseColor();
                    pc.setPurchaseRequestLine(lineEntity);
                    pc.setColor(ref(Color.class, colorDto.id()));
                    pc.setQuantity(colorDto.count());
                    return pc;
                }).toList();
                lineEntity.getColors().addAll(updatedColors);
        }

        return lineEntity;
    }

    /**
     * Get Purchase Request by ID
     *
     * @param id UUID of PurchaseRequest
     * @return PurchaseRequestResponseDto
     */
    @Transactional(readOnly = true)
    public PurchaseRequestResponseDto getById(UUID id) {

        PurchaseRequest entity = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("PurchaseRequest not found"));
        //map lines
        var entityLines =   entity.getLines().stream().map(res->{

                     List<SizeLineResponseDto> sizes = res.getSizes().stream().map(clr->{
                         return new SizeLineResponseDto(clr.getId(),
                                 clr.getSize() != null ? new NamedRef(clr.getSize().getId(),clr.getSize().getName()) : null,
                                 clr.getQuantity());
                     }).toList();

                    List<ColorLineResponseDto> colors = res.getColors().stream().map(clr->{
                            return new ColorLineResponseDto(clr.getId(),
                                    clr.getColor() != null ? new NamedRef(clr.getColor().getId(),clr.getColor().getName()) : null,
                                    clr.getQuantity());
                    }).toList();
                    //resolve item (stock,expense,etc)
                    NameIdCode item = itemResolverService.resolve(
                            res.getItemType(),
                            res.getItem()
                    );
            //map to dto
            return  PurchaseRequestDetailsResponseDto.fromEntity(res,sizes,colors,item);

         }).toList();

        //return
        return PurchaseRequestResponseDto.fromEntity(entity, entityLines);
    }
    /**
     * Get all Purchase Requests with pagination and filtering
     *
     * @param searchSpecification Specification for filtering
     * @param pageable            Pageable for pagination
     * @return Page of PurchaseRequestResponseListDto
     */
    @Transactional(readOnly = true)
    public Page<PurchaseRequestResponseListDto> getAll(Specification<PurchaseRequest> searchSpecification, Pageable pageable) {
        return  findAllSecuredPage(searchSpecification, pageable)
                .map(PurchaseRequestResponseListDto::fromEntity);
    }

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
