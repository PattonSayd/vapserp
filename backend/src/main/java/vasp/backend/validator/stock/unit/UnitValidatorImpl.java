package vasp.backend.validator.stock.unit;


import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.unit.UnitCreateDto;
import vasp.backend.dto.stock.unit.UnitDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.stock.UnitService;

@Slf4j
@Component
public class UnitValidatorImpl implements UnitValidator {

    private final UnitService unitService;

    public UnitValidatorImpl(UnitService colorService) {
        this.unitService = colorService;
    }

    @Override
    public void validate(UnitCreateDto createDto) {
        if (unitService.existByCode(createDto.code())) {
            log.error("Unit with name '{}' already exists", createDto.code());
            throw new AlreadyExistsException("Unit with name '" + createDto.code() + "' already exists");
        }

    }
}
