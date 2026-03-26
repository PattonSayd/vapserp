package vasp.backend.service.stock.size;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.stock.size.SizeGroupDetailCreateDto;
import vasp.backend.dto.stock.size.SizeGroupDetailDto;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.entities.stock.size.SizeGroupDetail;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.size.SizeGroupDetailRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.validator.stock.size.SizeGroupDetailValidator;

import java.util.List;
import java.util.Optional;
import java.util.UUID;


@Service
@Transactional
public class SizeGroupDetailService extends BaseService<SizeGroupDetail, SizeGroupDetailRepository> {

    private static final String businessOperation = ModuleItemEnum.SIZE_GROUP_DETAIL_CARD.name();
    private final EntityManager entityManager;
    private final SizeGroupDetailValidator sizeGroupDetailValidator;

    public SizeGroupDetailService(SizeGroupDetailRepository repository,
                                  PrivilegeService privilegeService,
                                  UserService userService,
                                  EntityManager entityManager,
                                  SizeGroupDetailValidator sizeGroupDetailValidator) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.sizeGroupDetailValidator = sizeGroupDetailValidator;
    }


    /* ------------------------------- Read ---------------------------------- */
    @Transactional(readOnly = true)
    public Page<SizeGroupDetailDto> getAll(Specification<SizeGroupDetail> searchSpecification, Pageable pageable) {
        return  findAllSecuredPage(searchSpecification, pageable)
                .map(res->SizeGroupDetailDto.fromEntity(res,null));
    }

    /** Find SizeGroupDetailDto by ID with privilege check.
     *
     * @param id UUID of the SizeGroupDetail.
     * @return Optional containing SizeGroupDetailDto if found, empty otherwise.
     */
    @Transactional(readOnly = true)
    public Optional<SizeGroupDetailDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(res->SizeGroupDetailDto.fromEntity(res,null));
    }

    /* ------------------------------- Actions -------------------------------- */

    /** Delete SizeGroupDetail by ID with privilege check.
     *
     * @param id UUID of the SizeGroupDetail to be deleted.
     * @return true if deletion was successful, false otherwise.
     */
    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /**    * Save new SizeGroupDetail entries after validation and checking for existing sizes in the group.
     *
     * @param dto Data transfer object containing size group ID and list of size IDs to be added.
     * @throws AlreadyExistsException if any of the sizes already exist in the specified size group.
     */
    @Transactional
    public void save(SizeGroupDetailCreateDto dto) {
        // 1) Validate DTO fields
        sizeGroupDetailValidator.validate(dto);
        // 2) Check for existing sizes in the group
        List<UUID> sizeIds = dto.sizeIds();
        // Check for existing sizes in the group
        List<UUID> existing = repository
                .findExistingSizeIdsInGroup(dto.groupId(), sizeIds);

        // If any sizes already exist in the group, throw an exception
        if (!existing.isEmpty()) {
            throw new AlreadyExistsException(
                    "Some sizes are already in this group: " + existing
            );
        }
        // 3) Save new SizeGroupDetail entries
        for (UUID sizeId : dto.sizeIds()) {
            SizeGroupDetail s = new SizeGroupDetail();
            s.setSizeGroup(entityManager.getReference(SizeGroup.class, dto.groupId()));
            s.setSize(entityManager.getReference(Size.class, sizeId));
           saveWithCreatePrivilege(businessOperation, s);
        }
    }

      /**     * Helper method to get a reference to an entity by its type and ID.
     *
     * @param type Class type of the entity.
     * @param id   UUID of the entity.
     * @param <E>  Type parameter for the entity.
     * @return Reference to the entity or null if ID is null.
     */
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    /**     * Update an existing SizeGroupDetail entry with new data.
     *
     * @param id        UUID of the SizeGroupDetail to be updated.
     * @param updateDto Data transfer object containing updated size group ID.
     * @return Updated SizeGroupDetailDto.
     * @throws IllegalArgumentException if the SizeGroupDetail with the given ID is not found.
     */
    @Transactional
    public SizeGroupDetailDto update(UUID id, SizeGroupDetailCreateDto updateDto) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setSizeGroup(ref(SizeGroup.class,updateDto.groupId()));
        }).map(res->SizeGroupDetailDto.fromEntity(res,null))
                .orElseThrow(() -> new IllegalArgumentException("Size Group Detail not found: " + id));
    }

    /* -----------------------------BUSINESS OPERATION --------------------------------*/
    /**
     * Specifies the business operation name for privilege checks.
     *
     * @return Business operation name as a String.
     */
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
    /**     * Find SizeGroupDetailDto by Size Group ID.
     *
     * @param id UUID of the Size Group.
     * @return SizeGroupDetailDto containing details of the Size Group and its sizes.
     * @throws NotFoundException if no Size Group details are found for the given ID.
     */
    @Transactional(readOnly = true)
    public SizeGroupDetailDto findBySizeGroupId(UUID id) {
        //Find Color Group Details by Group ID
        List<SizeGroupDetail> details =  repository.findBySizeGroup_Id(id);

        if(details.isEmpty()){
            throw new NotFoundException("Size Group not found");
        }
        //map result to -> {id,name}
        List<NamedRef> sizes = details.stream()
                .map(SizeGroupDetail::getSize)
                .map(res->{
                    return new NamedRef(res.getId(),res.getName());
                })
                .toList();

        return SizeGroupDetailDto.fromEntity(details.getFirst(),sizes);
    }
}