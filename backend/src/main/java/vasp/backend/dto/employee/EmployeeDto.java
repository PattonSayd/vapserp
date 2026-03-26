package vasp.backend.dto.employee;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.employee.Employee;

import java.util.UUID;

public record EmployeeDto(UUID id,
                          @NotEmptyOrNull String name, AuditableDtoImpl auditable) {

    public static EmployeeDto fromEntity(Employee employee) {
        return new EmployeeDto(employee.getId(), employee.getName(), AuditableMapper.fromEntity(employee));
    }

    public static Employee toEntity(EmployeeDto employeeDto) {
        Employee employee = new Employee();
        employee.setId(employeeDto.id);
        employee.setName(employeeDto.name);
        return employee;
    }
}
