package vasp.backend.validator.stock.size;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.service.stock.size.SizeGroupService;

@Slf4j
@Component
public class SizeGroupValidatorImpl implements SizeGroupValidator {

    private final SizeGroupService sizeGroupService;

    public SizeGroupValidatorImpl(SizeGroupService sizeGroupService) {
        this.sizeGroupService = sizeGroupService;
    }

    @Override
    public void validate(String name) {

    }
}
