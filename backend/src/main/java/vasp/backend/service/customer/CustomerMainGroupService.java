package vasp.backend.service.customer;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.PatchSingleStringRequestDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupCreateDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;
import vasp.backend.entities.customer.CustomerMainGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.customer.CustomerMainGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;
import vasp.backend.validator.Validator;

import java.util.Optional;
import java.util.UUID;


@Service
public class CustomerMainGroupService extends BaseService<CustomerMainGroup, CustomerMainGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD.name();
    private final Validator<CustomerMainGroup> validator;

    public CustomerMainGroupService(
            CustomerMainGroupRepository repository,
            PrivilegeService privilegeService,
            UserService userService, Validator<CustomerMainGroup> validator) {
        super(repository, privilegeService, userService);
        this.validator = validator;
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<CustomerMainGroupDto> getAll(Specification<CustomerMainGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(CustomerMainGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<CustomerMainGroupDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(CustomerMainGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<CustomerMainGroup> findById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null);
    }

    public boolean existsByName(String name) {
        return repository.existsByNameIgnoreCase(name);
    }

    //---------------------------Action------------------------------------------------------

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public CustomerMainGroupDto save(CustomerMainGroupCreateDto customerMainGroupCreateDto) {
        CustomerMainGroup customerMainGroup = new CustomerMainGroup();
        customerMainGroup.setName(customerMainGroupCreateDto.name());

        var saved = saveWithCreatePrivilege(businessOperation, customerMainGroup);
        return CustomerMainGroupDto.fromEntity(saved);
    }

    @Transactional
    public void update(UUID id, PatchSingleStringRequestDto patch) {
        // Find current entity
        CustomerMainGroup current = findById(id)
                .orElseThrow(() -> new NotFoundException("Main group not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);

        repository.save(current);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
