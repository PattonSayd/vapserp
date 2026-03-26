package vasp.backend.validator.stock.color;


import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.color.ColorCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.stock.color.ColorService;

@RequiredArgsConstructor
@Slf4j
@Component
public class ColorValidatorImpl implements ColorValidator {

    @Autowired
    private ColorService colorService;

    @Override
    public void validate(ColorCreateDto createDto) {
        if (colorService.checkByName(createDto.name())) {
            log.error("Color with name '{}' already exists", createDto.name());
            throw new AlreadyExistsException("Color with name '" + createDto.name() + "' already exists");
        }

    }
}
