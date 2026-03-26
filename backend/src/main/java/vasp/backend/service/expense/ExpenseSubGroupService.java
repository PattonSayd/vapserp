package vasp.backend.service.expense;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.expense.ExpenseSubGroupCreateDto;
import vasp.backend.dto.expense.ExpenseSubGroupDto;
import vasp.backend.entities.ExpenseMainGroup;
import vasp.backend.entities.ExpenseSubGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.expense.ExpenseSubGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class ExpenseSubGroupService extends BaseService<ExpenseSubGroup, ExpenseSubGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.ADDRESS_DEFINITION_CARD.name();
    private final EntityManager entityManager;

    public ExpenseSubGroupService(ExpenseSubGroupRepository repository, PrivilegeService privilegeService, UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<ExpenseSubGroupDto> getAll(Specification<ExpenseSubGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(ExpenseSubGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<ExpenseSubGroupDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(ExpenseSubGroupDto::fromEntity);
    }

    @Transactional
    public void save(ExpenseSubGroupCreateDto dto) {

        if(repository.existsByName(dto.name())){
            throw new AlreadyExistsException(String.format("Expense sub group with name '%s' already exists", dto.name()));
        }

        ExpenseSubGroup subGroup = ExpenseSubGroupCreateDto.toEntity(dto);
        subGroup.setName(dto.name());
        subGroup.setExpenseMainGroup(ref(ExpenseMainGroup.class,dto.mainGroupId()));
        saveWithCreatePrivilege(businessOperation, subGroup);
    }

    @Transactional
    public void update(UUID id,ExpenseSubGroupCreateDto dto) {

        // 🔍 1️⃣ Find existing customer or throw if not found
        ExpenseSubGroup expenseSubGroup = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Customer not found: " + id));

        if(repository.existsByName(dto.name())){
            throw new AlreadyExistsException(String.format("Expense sub group with name '%s' already exists", dto.name()));
        }

        expenseSubGroup.setName(dto.name());
        expenseSubGroup.setExpenseMainGroup(ref(ExpenseMainGroup.class,dto.mainGroupId()));
        saveWithCreatePrivilege(businessOperation, expenseSubGroup);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Override
    protected String businessOperation() {
        return "";
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
