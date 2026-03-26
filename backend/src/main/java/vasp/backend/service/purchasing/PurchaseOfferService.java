package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.common.DocumentNumberService;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.purchasing.purchaseOffer.PurchaseOfferCreateDetailDto;
import vasp.backend.dto.purchasing.purchaseOffer.PurchaseOfferCreateDto;
import vasp.backend.dto.purchasing.purchaseOffer.PurchaseOfferResponseDto;
import vasp.backend.entities.Project;
import vasp.backend.entities.User;
import vasp.backend.entities.purchasing.PurchaseColor;
import vasp.backend.entities.purchasing.PurchaseSize;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOfferLine;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.purchasing.PurchaseOfferRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;
import vasp.backend.validator.Validator;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class PurchaseOfferService extends BaseService<PurchaseOffer, PurchaseOfferRepository> {
    private final EntityManager entityManager;
    private final Validator<PurchaseOfferCreateDto> createValidator;
    private final DocumentNumberService documentNumberService;

    private static final String businessOperation = ModuleItemEnum.PURCHASE_OFFER.name();


    public PurchaseOfferService(PurchaseOfferRepository repository,
                                PrivilegeService privilegeService,
                                UserService userService, EntityManager entityManager,
                                Validator<PurchaseOfferCreateDto> createValidator,
                                DocumentNumberService documentNumberService) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.createValidator = createValidator;
        this.documentNumberService = documentNumberService;
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    /**
     * Get all purchase offers with filtering and pagination
     *
     * @param searchSpecification Specification for filtering
     * @param pageable            Pageable object for pagination
     * @return Page of PurchaseOfferResponseDto
     */
    @Transactional(readOnly = true)
    public Page<PurchaseOfferResponseDto> getAll(Specification<PurchaseOffer> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(PurchaseOfferResponseDto::fromEntity);
    }

//    @Transactional(readOnly = true)
//    public Page<PurchaseOfferResponseDto> getById(UUID id) {
//
//        PurchaseOffer purchaseOrder  =  repository.findById(id).orElseThrow(() -> new NotFoundException("Document not found: " + id));
//
//
//        PurchaseOfferResponseDto.fromEntity(purchaseOrder);
//
//    }

    /**
     * Create a new purchase offer
     *
     * @param dto PurchaseOfferCreateDto containing the data for the new purchase offer
     * @return DocumentResponseDto with the ID, document serial, and document number of the created purchase offer
     */
    @Transactional
    public DocumentResponseDto create(PurchaseOfferCreateDto dto) {
        //validate dto
        createValidator.validate(dto);
        //next Doc№
        Long nextDocNumber = documentNumberService.getNextNumber(dto.documentSerial(), businessOperation);
        //entity creation
        PurchaseOffer entity = PurchaseOfferCreateDto.fromDto(dto);
        //set generated doc number
        entity.setDocumentNumber(nextDocNumber);
        //map details
        List<PurchaseOfferLine> mappedDetails = getLines(dto, entity);
        //set lines
        entity.setLines(mappedDetails);
        //save entity
        repository.save(entity);
        //return
        return new DocumentResponseDto(entity.getId(),dto.documentSerial(), entity.getDocumentNumber() );

    }


    /**     * Map purchase offer lines from DTO to entity
     *
     * @param dto    PurchaseOfferCreateDto containing the data
     * @param entity PurchaseOffer entity to which the lines belong
     * @return List of mapped PurchaseOfferLine entities
     */
    private List<PurchaseOfferLine> getLines(PurchaseOfferCreateDto dto, PurchaseOffer entity) {
        //map details
        return dto.details().stream().map(req->{
            //dto to entity
            var line =  PurchaseOfferCreateDetailDto.fromDto(entity,req);
            //get colors
            line.setColors(purchaseColors(line,req.colors()));
            //get sizes
            line.setSizes(purchaseSizes(line,req.sizes()));
            //set references
            line.setProject(ref(Project.class,req.projectId()));
            line.setApproverUser(ref(User.class,req.approverUserId()));
            //return line
            return line;
        }).toList();
    }

    /**     * Map colors from DTO to entity
     *
     * @param offerLine PurchaseOfferLine entity to which the colors belong
     * @param colors    List of PartialColorCreateDto containing the color data
     * @return List of mapped PurchaseColor entities
     */
    private List<PurchaseColor> purchaseColors(PurchaseOfferLine offerLine, List<PartialColorCreateDto> colors) {
        if (colors == null || colors.isEmpty()) return List.of();

        return colors.stream().map(color -> {
            PurchaseColor pc = new PurchaseColor();
            pc.setPurchaseOfferLine(offerLine);
            pc.setColor(ref(Color.class, color.id()));
            pc.setQuantity(color.count());
            return pc;
        }).collect(Collectors.toList());
    }

    /**     * Map sizes from DTO to entity
     *
     * @param purchaseOfferLine PurchaseOfferLine entity to which the sizes belong
     * @param colors            List of PartialSizeCreateDto containing the size data
     * @return List of mapped PurchaseSize entities
     */
    private List<PurchaseSize> purchaseSizes(PurchaseOfferLine purchaseOfferLine, List<PartialSizeCreateDto> colors) {
        if (colors == null || colors.isEmpty()) return List.of();

        return colors.stream().map(color -> {
            PurchaseSize pc = new PurchaseSize();
            pc.setPurchaseOfferLine(purchaseOfferLine);
            pc.setSize(ref(Size.class, color.id()));
            pc.setQuantity(color.count());
            return pc;
        }).collect(Collectors.toList());
    }


    /**     * Apply a reference entity if the ID is present in the JsonNullable
     *
     * @param idNullable JsonNullable containing the ID
     * @param type       Class of the reference entity
     * @param setter     Consumer to set the reference entity
     * @param <V>        Type of the ID value
     * @param <E>        Type of the reference entity
     */
    private <V, E> void applyReferenceIfPresent(org.openapitools.jackson.nullable.JsonNullable<V> idNullable, Class<E> type, java.util.function.Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }
}
