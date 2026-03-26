package vasp.backend.validator.stock.size;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.service.stock.size.SizeService;

@Slf4j
@Component
public class SizeValidatorImpl implements SizeValidator {

    private final SizeService sizeService;

    public SizeValidatorImpl(SizeService sizeService) {
        this.sizeService = sizeService;
    }

    @Override
    public void validate(String name) {

    }
}
