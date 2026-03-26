package vasp.backend.service.stock;

import jakarta.persistence.EntityManager;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.subGroup.StockSubGroupCreateDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupUpdateDto;
import vasp.backend.entities.stock.StockMainGroup;
import vasp.backend.entities.stock.StockSubGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.StockSubGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
@Slf4j
public class StockSubGroupService extends BaseService<StockSubGroup, StockSubGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.PRODUCT_DEFINITION_CARD.name();
    private final StockSubGroupRepository stockSubGroupRepository;
    private final EntityManager entityManager;

    public StockSubGroupService(StockSubGroupRepository repository,
                                PrivilegeService privilegeService,
                                UserService userService,
                                StockSubGroupRepository stockSubGroupRepository,
                                EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.stockSubGroupRepository = stockSubGroupRepository;
        this.entityManager = entityManager;
    }

    /**
     * Retrieve a paginated list of Stock SubGroups with security checks and convert to DTOs
     *
     * @param searchSpecification Specification for filtering Stock SubGroups
     * @param pageable            Pageable object for pagination and sorting
     * @return Page of StockSubGroupDto
     */
    @Transactional(readOnly = true)
    public Page<StockSubGroupDto> getAll(Specification<StockSubGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification,pageable).map(StockSubGroupDto::fromEntity);
    }

    /**
     * @return Boolean
     */
    public boolean existByName(String name) {
        return stockSubGroupRepository.existsByNameIgnoreCase(name);
    }

    /**
     * Find a Stock SubGroup by its ID and convert to DTO
     *
     * @param id UUID of the Stock SubGroup
     * @return Optional containing StockSubGroupDto if found, empty otherwise
     */
    @Transactional(readOnly = true)
    public Optional<StockSubGroupDto> findDtoById(UUID id) {
        return  repository.findById(id).map(StockSubGroupDto::fromEntity);
    }

    /**
     * Find a Stock SubGroup by its ID with security checks
     *
     * @param id UUID of the Stock SubGroup
     * @return Optional containing StockSubGroupDto if found and accessible, empty otherwise
     */
    public Optional<StockSubGroupDto> findById(UUID id) {
        return findByIdSecured(id,null).map(StockSubGroupDto::fromEntity);
    }

    /**
     * Delete a Stock SubGroup by its ID
     *
     * @param id UUID of the Stock SubGroup to delete
     * @return true if deletion was successful, false otherwise
     */
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /**
     * Create a new Stock SubGroup
     *
     * @param dto StockSubGroupCreateDto containing data for the new Stock SubGroup
     */
    @Transactional
    public void save(StockSubGroupCreateDto dto) {

        if(repository.existsByNameAndMainGroup_Id(dto.name(), dto.mainGroupId())) {
            log.error("Sub Group with name '{}' already exists in Main Group '{}'", dto.name(), dto.mainGroupId());
            throw new AlreadyExistsException("Subgroup with name '" + dto.name() + "' already exists in the specified Main Group");
        }
        //entity
        StockSubGroup subGroup = new StockSubGroup();
        subGroup.setName(dto.name());
        subGroup.setMainGroup(ref(StockMainGroup.class, dto.mainGroupId()));
        //save
        saveWithCreatePrivilege(businessOperation, subGroup);
    }



    /**
     * Update existing Stock SubGroup
     *
     * @param id       UUID of the Stock SubGroup to update
     * @throws IllegalArgumentException if the Stock SubGroup with the given ID is not found
     */
    public void update(UUID id, StockSubGroupUpdateDto updateDto) {
        //Find by id
        StockSubGroup current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Sub group not found: " + id));
        // 🧩 2️⃣ Update name
        JsonNullableUtils.changeIfPresent(updateDto.name(), name -> {
            //check name
            if (existByName(name)) {
                throw new AlreadyExistsException("Sub group with name '" + name + "' already exists.");
            }
            current.setName(name);
        });
        // 🧩 3️⃣ Update relation by UUID (mainGroupId)
        JsonNullableUtils.changeIfPresent(updateDto.mainGroupId(), uuid -> {
            // safeRef = a helper that gets reference by id (lazy)
            current.setMainGroup(ref(StockMainGroup.class, uuid));
        });
        //save
        saveWithCreatePrivilege(businessOperation, current);
    }

    /*---------------------------Helper--------------------------------------------------- */

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean checkMainGroupIdAndSubGroupId(UUID mainGroupId,UUID subGroupId) {
        return repository.existsByMainGroupIdAndId(mainGroupId,subGroupId);
    }
}
