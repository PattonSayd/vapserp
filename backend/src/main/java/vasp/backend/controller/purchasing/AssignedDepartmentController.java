package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.assignedDepartment.AssignedDepartmentCreateDto;
import vasp.backend.dto.purchasing.assignedDepartment.AssignedDepartmentDto;
import vasp.backend.dto.purchasing.assignedDepartment.AssignedDepartmentUpdateDto;
import vasp.backend.entities.purchasing.AssignedDepartment;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.AssignedDepartmentService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/assigned-department")
public class AssignedDepartmentController {

    private final AssignedDepartmentService assignedDepartmentService;
    private final SearchSpecification<AssignedDepartment> filtersSpecification;
    private final Validator<AssignedDepartmentCreateDto> createDtoValidator;

    public AssignedDepartmentController(
            AssignedDepartmentService assignedDepartmentService,
            SearchSpecification<AssignedDepartment> filtersSpecification, Validator<AssignedDepartmentCreateDto> createDtoValidator
    ) {
        this.assignedDepartmentService = assignedDepartmentService;
        this.filtersSpecification = filtersSpecification;
        this.createDtoValidator = createDtoValidator;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<AssignedDepartmentDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(assignedDepartmentService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<AssignedDepartmentDto> getById(@PathVariable UUID id) {
        return assignedDepartmentService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("AssignedDepartment not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<CardResponseDto> create(@Valid @RequestBody AssignedDepartmentCreateDto createDto) {

        createDtoValidator.validate(createDto);
        
        return ResponseWrapper.success(assignedDepartmentService.save(createDto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody AssignedDepartmentUpdateDto patch) {
        assignedDepartmentService.update(id, patch);
        return ResponseWrapper.success("AssignedDepartment updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = assignedDepartmentService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "AssignedDepartment deleted")
                : ResponseWrapper.error("AssignedDepartment not found");
    }
}
