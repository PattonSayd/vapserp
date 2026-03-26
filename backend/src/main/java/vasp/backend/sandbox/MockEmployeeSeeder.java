package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import vasp.backend.entities.employee.Employee;
import vasp.backend.repositories.employee.EmployeeRepository;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockEmployeeSeeder {
    private final EmployeeRepository employeeRepository;

    public void seedMockEmployees() {
        try {
            if (employeeRepository.count() < 2) {

                Employee employee1 = new Employee();
                employee1.setName("John Doe");

                Employee employee2 = new Employee();
                employee2.setName("Jane Smith");

                Employee employee3 = new Employee();
                employee3.setName("Alice Johnson");

                Employee employee4 = new Employee();
                employee4.setName("Bob Brown");

                employeeRepository.saveAll(List.of(employee1, employee2, employee3, employee4));

                log.info("Mock expense data seeding is not implemented yet.");
            }
        } catch (Exception e) {
            log.error("Error seeding mock expenses: {}", e.getMessage());
        }
    }
}
