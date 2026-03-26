package vasp.backend.validator.stock.unit;

import vasp.backend.dto.stock.unit.UnitCreateDto;
import vasp.backend.dto.stock.unit.UnitDto;


public interface UnitValidator {
    void validate(UnitCreateDto createDto);
}
