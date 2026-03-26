package vasp.backend.validator.purchasing.assignedDepartment;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.assignedDepartment.AssignedDepartmentCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.purchasing.AssignedDepartmentService;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class AssignedDepartmentCreateValidatorImpl implements Validator<AssignedDepartmentCreateDto> {

    private final AssignedDepartmentService assignedDepartmentService;

    public AssignedDepartmentCreateValidatorImpl(AssignedDepartmentService assignedDepartmentService) {
        this.assignedDepartmentService = assignedDepartmentService;
    }

    @Override
    public void validate(AssignedDepartmentCreateDto dto) {
        // Validate code is not null or blank
        if (dto.code() == null || dto.code().isBlank()) {
            throw new GeneralValidationException("Assigned Department code must not be empty.");
        }

        // Optionally validate code format (e.g., alphanumeric, max length 20)
        if (!dto.code().matches("^[A-Za-z0-9_-]{1,20}$")) {
            throw new GeneralValidationException("Assigned Department code must be alphanumeric and up to 20 characters.");
        }

        // Validate name is not null or blank
        if (dto.name() == null || dto.name().isBlank()) {
            throw new GeneralValidationException("Assigned Department name must not be empty.");
        }

        // Optionally validate name length
        if (dto.name().length() > 100) {
            throw new GeneralValidationException("Assigned Department name must not exceed 100 characters.");
        }

        // Check if a department with the same code already exists
        if (assignedDepartmentService.existsByCode(dto.code())) {
            throw new AlreadyExistsException("Assigned Department with code " + dto.code() + " already exists.");
        }
    }
}
