package vasp.backend.controller.employee;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.employee.EmployeeCreateDto;
import vasp.backend.dto.employee.EmployeeDto;
import vasp.backend.dto.employee.EmployeeUpdateDto;
import vasp.backend.entities.employee.Employee;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.employee.EmployeeService;

import java.util.UUID;

@RestController
@RequestMapping("/api/employee")
public class EmployeeController {
    private final EmployeeService employeeService;
    private final SearchSpecification<Employee> filtersSpecification;

    public EmployeeController(EmployeeService employeeService, SearchSpecification<Employee> filtersSpecification) {
        this.employeeService = employeeService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<EmployeeDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(employeeService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<EmployeeDto> getById(@PathVariable UUID id) {
        return employeeService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Employee not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody EmployeeCreateDto employeeCreateDto) {
        employeeService.save(employeeCreateDto);
        return ResponseWrapper.success("Employee created successfully");
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<String> update(
            @PathVariable UUID id,
            @Valid
            @RequestBody EmployeeUpdateDto patch) {
        //update
        employeeService.update(id, patch);

        return ResponseWrapper.success("Currency updated successfully");
    }


    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = employeeService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Employee deleted")
                : ResponseWrapper.error("Employee not found");
    }

}
