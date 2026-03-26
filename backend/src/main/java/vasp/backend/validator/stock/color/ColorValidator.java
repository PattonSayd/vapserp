package vasp.backend.validator.stock.color;

import vasp.backend.dto.stock.color.ColorCreateDto;


public interface ColorValidator {
    void validate(ColorCreateDto createDto);
}
