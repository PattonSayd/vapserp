package vasp.backend.repositories.employee;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.employee.Employee;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface EmployeeRepository extends BaseRepository<Employee> {
}
