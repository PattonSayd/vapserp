package vasp.backend.service.customer;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupCreateDto;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupDto;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupUpdateDto;
import vasp.backend.entities.customer.CustomerMainGroup;
import vasp.backend.entities.customer.CustomerSubGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.customer.CustomerSubGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;


@Service
@Transactional
public class CustomerSubGroupService extends BaseService<CustomerSubGroup, CustomerSubGroupRepository> {
    private static final String businessOperation = ModuleItemEnum.CUSTOMER_SUB_GROUP_DEFINITION_CARD.name();
    private final EntityManager entityManager;

    public CustomerSubGroupService(CustomerSubGroupRepository repository,
                                   PrivilegeService privilegeService,
                                   UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    //region Read

    /// Retrieves all Customer Subgroups
    /// with ignoring data by user <p>previlegy<p/>
    ///
    /// @return Page<CustomerSubGroupDto>
    @Transactional(readOnly = true)
    public Page<CustomerSubGroupDto> getAll(Specification<CustomerSubGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(CustomerSubGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<CustomerSubGroupDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(CustomerSubGroupDto::fromEntity);
    }

    public boolean existsByName(String name) {
        return repository.existsByNameIgnoreCase(name);
    }
    //endregion

    //region Action
    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public CustomerSubGroupDto save(CustomerSubGroupCreateDto dto) {

        CustomerSubGroup subGroup = new CustomerSubGroup();
        subGroup.setMainGroup(ref(CustomerMainGroup.class, dto.mainGroupId()));
        subGroup.setName(dto.name());

        var saved = saveWithCreatePrivilege(businessOperation, subGroup);
        return CustomerSubGroupDto.fromEntity(saved);
    }

    //endregion

    @Transactional
    public void update(UUID id, CustomerSubGroupUpdateDto updateDto) {
       //Find by id
        CustomerSubGroup current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Sub group not found: " + id));

        JsonNullableUtils.changeIfPresent(updateDto.name(), current::setName);
        // 🧩 3️⃣ Update relation by UUID (mainGroupId)
        JsonNullableUtils.changeIfPresent(updateDto.mainGroupId(), uuid -> {
            // safeRef = a helper that gets reference by id (lazy)
            current.setMainGroup(ref(CustomerMainGroup.class, uuid));
        });
        // Update entity fields
        repository.save(current);
    }

    //---------------------------Helper------------------------------------------------------


    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }

    @Transactional(readOnly = true)
    public CustomerMainGroupDto findMainGroupBySubGroupId(UUID uuid) {
        CustomerMainGroup main = repository.findMainGroupBySubGroupId(uuid)
                .orElseThrow(() -> new NotFoundException("Sub group not found: " + uuid));
        return CustomerMainGroupDto.fromEntity(main);
    }
}
