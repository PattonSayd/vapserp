package vasp.backend.service.expense;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.expense.ExpenseCreateDto;
import vasp.backend.dto.expense.ExpenseDto;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.Expense;
import vasp.backend.entities.ExpenseMainGroup;
import vasp.backend.entities.ExpenseSubGroup;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.expense.ExpenseRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class ExpenseService extends BaseService<Expense, ExpenseRepository> {

    private static final String businessOperation = ModuleItemEnum.EXPENSE_DEFINITION_CARD.name();
    private final EntityManager entityManager;

    public ExpenseService(ExpenseRepository repository, PrivilegeService privilegeService, UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<ExpenseDto> getAll(Specification<Expense> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(ExpenseDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<ExpenseDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(ExpenseDto::fromEntity);
    }

    @Transactional
    public void save(ExpenseCreateDto dto) {

        if (repository.existsByCode((dto.code()))) {
            throw new AlreadyExistsException("Expense with code '" + dto.code() + "' already exists.");
        }

        Expense exp = new Expense();
        exp.setName(dto.name());
        exp.setCode(dto.code());
        exp.setTaxCode(dto.taxCode());
        exp.setForeignName(dto.foreignName());
        //ref
        exp.setExpenseMainGroup(ref(ExpenseMainGroup.class, dto.mainGroupId()));
        exp.setExpenseSubGroup(ref(ExpenseSubGroup.class, dto.subGroupId()));
        exp.setUnit(ref(Unit.class, dto.unitId()));
        exp.setTax(ref(Tax.class, dto.taxId()));
        exp.setAccountingAccount(ref(AccountingAccount.class, dto.accountId()));

        saveWithCreatePrivilege(businessOperation, exp);
    }

    @Transactional
    public void update(UUID id, ExpenseCreateDto dto) {

        Expense existingExpense = repository.findById(id).orElseThrow(() -> new NotFoundException("Expense not found: " + id));

        if (repository.existsByCode((dto.code()))) {
            throw new AlreadyExistsException("Expense with code '" + dto.code() + "' already exists.");
        }

        if (repository.existsByCode((dto.name()))) {
            throw new AlreadyExistsException("Expense with name '" + dto.name() + "' already exists.");
        }

        existingExpense.setName(dto.name());
        existingExpense.setCode(dto.code());
        existingExpense.setTaxCode(dto.taxCode());
        existingExpense.setForeignName(dto.foreignName());
        //ref
        existingExpense.setExpenseMainGroup(ref(ExpenseMainGroup.class, dto.mainGroupId()));
        existingExpense.setExpenseSubGroup(ref(ExpenseSubGroup.class, dto.subGroupId()));
        existingExpense.setUnit(ref(Unit.class, dto.unitId()));
        existingExpense.setTax(ref(Tax.class, dto.taxId()));
        existingExpense.setAccountingAccount(ref(AccountingAccount.class, dto.accountId()));

        saveWithCreatePrivilege(businessOperation, existingExpense);
    }

    /// Utility method to get a reference to an entity by its type and ID.
    /// This method helps in setting up relationships without loading the entire entity.
    ///
    /// @param type Class of the entity
    /// @param id   UUID of the entity
    /// @param <E>  Type parameter for the entity class
    ///
    /// @return Reference to the entity or null if the ID is null
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
