package vasp.backend.service.expense;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.expense.ExpenseMainGroupDto;
import vasp.backend.entities.ExpenseMainGroup;
import vasp.backend.entities.stock.Stock;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.expense.ExpenseMainGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class ExpenseMainGroupService extends BaseService<ExpenseMainGroup, ExpenseMainGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.ADDRESS_DEFINITION_CARD.name();

    public ExpenseMainGroupService(ExpenseMainGroupRepository repository, PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    @Transactional(readOnly = true)
    public Page<ExpenseMainGroupDto> getAll(Specification<ExpenseMainGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(ExpenseMainGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<ExpenseMainGroupDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(ExpenseMainGroupDto::fromEntity);
    }

    @Transactional
    public void save(SingleStringRequestDTo dto) {

        if(repository.existsByName(dto.name())){
            throw new AlreadyExistsException(String.format("Expense main group with name '%s' already exists", dto.name()));
        }

        ExpenseMainGroup mainGroup = new ExpenseMainGroup();
        mainGroup.setName(dto.name());

        saveWithCreatePrivilege(businessOperation, mainGroup);
    }

    @Transactional
    public void update(UUID id,SingleStringRequestDTo dto) {

        ExpenseMainGroup existingData = repository.findById(id).orElseThrow(() -> new NotFoundException("Expense main group not found: " + id));

        if(repository.existsByName(dto.name())){
            throw new AlreadyExistsException(String.format("Expense main group with name '%s' already exists", dto.name()));
        }
        existingData.setName(dto.name());
        saveWithCreatePrivilege(businessOperation, existingData);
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
