package vasp.backend.service.employee;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.employee.EmployeeCreateDto;
import vasp.backend.dto.employee.EmployeeDto;
import vasp.backend.dto.employee.EmployeeUpdateDto;
import vasp.backend.entities.employee.Employee;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.employee.EmployeeRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class EmployeeService extends BaseService<Employee, EmployeeRepository> {
    private static final String businessOperation = ModuleItemEnum.CUSTOMER_DEFINITION_CARD.name();

    public EmployeeService(
            EmployeeRepository repository,
            PrivilegeService privilegeService,
            UserService userService) {
        super(repository, privilegeService, userService);
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<EmployeeDto> getAll(Specification<Employee> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(EmployeeDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<EmployeeDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return repository.findById(id).map(EmployeeDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public EmployeeDto save(EmployeeCreateDto employee) {
        Employee entity = new Employee();
        entity.setName(employee.name());
        var saved = saveWithCreatePrivilege(businessOperation, entity);
        return EmployeeDto.fromEntity(saved);
    }

    @Transactional
    public void update(UUID id, EmployeeUpdateDto updateDto) {
        Employee current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Employee group not found: " + id));

        JsonNullableUtils.changeIfPresent(updateDto.name(), current::setName);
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
