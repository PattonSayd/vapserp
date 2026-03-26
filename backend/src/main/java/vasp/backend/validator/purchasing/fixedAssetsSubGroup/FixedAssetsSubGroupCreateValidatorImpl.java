package vasp.backend.validator.purchasing.fixedAssetsSubGroup;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.fixedAssetsSubGroup.FixedAssetsSubGroupCreateDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.purchasing.FixedAssetsMainGroupService;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class FixedAssetsSubGroupCreateValidatorImpl implements Validator<FixedAssetsSubGroupCreateDto> {

    private final FixedAssetsMainGroupService fixedAssetsMainGroupService;

    public FixedAssetsSubGroupCreateValidatorImpl(
            FixedAssetsMainGroupService fixedAssetsMainGroupService) {
        this.fixedAssetsMainGroupService = fixedAssetsMainGroupService;
    }

    @Override
    public void validate(FixedAssetsSubGroupCreateDto dto) {
        // Validate mainGroupId
        if (dto.mainGroupId() == null || !fixedAssetsMainGroupService.existsById(dto.mainGroupId())) {
            throw new NotFoundException("Main Group with id " + dto.mainGroupId() + " does not exist.");
        }

        // Validate name
        if (dto.name() == null || dto.name().isBlank()) {
            throw new GeneralValidationException("Sub Group name must not be empty.");
        }
        if (dto.name().length() > 100) {
            throw new GeneralValidationException("Sub Group name must not exceed 100 characters.");
        }
    }
}
