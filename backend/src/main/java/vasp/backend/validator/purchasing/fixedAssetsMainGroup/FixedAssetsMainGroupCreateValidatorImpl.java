package vasp.backend.validator.purchasing.fixedAssetsMainGroup;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.fixedAssetsMainGroup.FixedAssetsMainGroupCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.purchasing.FixedAssetsMainGroupService;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class FixedAssetsMainGroupCreateValidatorImpl implements Validator<FixedAssetsMainGroupCreateDto> {

    private final FixedAssetsMainGroupService fixedAssetsMainGroupService;

    public FixedAssetsMainGroupCreateValidatorImpl(FixedAssetsMainGroupService fixedAssetsMainGroupService) {
        this.fixedAssetsMainGroupService = fixedAssetsMainGroupService;
    }

    @Override
    public void validate(FixedAssetsMainGroupCreateDto dto) {
        // Validate name
        if (dto.name() == null || dto.name().isBlank()) {
            throw new GeneralValidationException("Main Group name must not be empty.");
        }
        if (dto.name().length() > 100) {
            throw new GeneralValidationException("Main Group name must not exceed 100 characters.");
        }

        // Check for duplicate name
        if (fixedAssetsMainGroupService.existsByName(dto.name())) {
            throw new AlreadyExistsException("Main Group with name " + dto.name() + " already exists.");
        }
    }
}
