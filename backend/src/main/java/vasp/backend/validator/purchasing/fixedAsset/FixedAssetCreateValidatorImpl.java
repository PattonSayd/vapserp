package vasp.backend.validator.purchasing.fixedAsset;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.fixedAsset.FixedAssetCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.employee.EmployeeService;
import vasp.backend.service.purchasing.*;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class FixedAssetCreateValidatorImpl implements Validator<FixedAssetCreateDto> {

    private final FixedAssetService fixedAssetService;
    private final AssignedDepartmentService assignedDepartmentService;
    private final EmployeeService employeeService;
    private final FixedAssetsMainGroupService fixedAssetsMainGroupService;
    private final FixedAssetsSubGroupService fixedAssetsSubGroupService;
    private final FixedAssetsAccountingGroupService accountingGroupService;

    public FixedAssetCreateValidatorImpl(FixedAssetService fixedAssetService,
                                         AssignedDepartmentService assignedDepartmentService,
                                         EmployeeService employeeService,
                                         FixedAssetsMainGroupService fixedAssetsMainGroupService, FixedAssetsSubGroupService fixedAssetsSubGroupService,
                                         FixedAssetsAccountingGroupService accountingGroupService) {
        this.fixedAssetService = fixedAssetService;
        this.assignedDepartmentService = assignedDepartmentService;
        this.employeeService = employeeService;
        this.fixedAssetsMainGroupService = fixedAssetsMainGroupService;
        this.fixedAssetsSubGroupService = fixedAssetsSubGroupService;
        this.accountingGroupService = accountingGroupService;
    }

    @Override
    public void validate(FixedAssetCreateDto dto) {
        // Validate code
        if (dto.code() == null || dto.code().isBlank()) {
            throw new GeneralValidationException("Fixed Asset code must not be empty.");
        }
        if (!dto.code().matches("^[A-Za-z0-9_-]{1,20}$")) {
            throw new GeneralValidationException("Fixed Asset code must be alphanumeric and up to 20 characters.");
        }

        // Validate name
        if (dto.name() == null || dto.name().isBlank()) {
            throw new GeneralValidationException("Fixed Asset name must not be empty.");
        }
        if (dto.name().length() > 100) {
            throw new GeneralValidationException("Fixed Asset name must not exceed 100 characters.");
        }

        // Validate unitId
        if (dto.unitId() == null) {
            throw new GeneralValidationException("Unit must be specified for the Fixed Asset.");
        }

        // Validate optional assignedDepartmentId
        if (dto.assignedDepartmentId() != null && !assignedDepartmentService.existsById(dto.assignedDepartmentId())) {
            throw new NotFoundException("Assigned Department with id " + dto.assignedDepartmentId() + " does not exist.");
        }

        // Validate optional assignedEmployeeId
        if (dto.assignedEmployeeId() != null && !employeeService.existsById(dto.assignedEmployeeId())) {
            throw new NotFoundException("Assigned Employee with id " + dto.assignedEmployeeId() + " does not exist.");
        }

        // Validate optional mainGroupId
        if (dto.mainGroupId() != null && !fixedAssetsMainGroupService.existsById(dto.mainGroupId())) {
            throw new NotFoundException("Main Group with id " + dto.mainGroupId() + " does not exist.");
        }

        // Validate optional subGroupId
        if (dto.subGroupId() != null && !fixedAssetsSubGroupService.existsById(dto.subGroupId())) {
            throw new NotFoundException("Sub Group with id " + dto.subGroupId() + " does not exist.");
        }

        // Validate optional accountingGroupId
        if (dto.accountingGroupId() != null && !accountingGroupService.existsById(dto.accountingGroupId())) {
            throw new NotFoundException("Accounting Group with id " + dto.accountingGroupId() + " does not exist.");
        }

        // Validate depreciationRate
        if (dto.depreciationRate() == null || dto.depreciationRate() <= 0) {
            throw new GeneralValidationException("Depreciation rate must be a positive number.");
        }

        // Check for duplicate code
        if (fixedAssetService.existsByCode(dto.code())) {
            throw new AlreadyExistsException("Fixed Asset with code " + dto.code() + " already exists.");
        }
    }
}
