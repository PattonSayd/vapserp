package vasp.backend.validator.stock.color;

import vasp.backend.dto.stock.color.ColorGroupDetailCreateDto;

public interface ColorGroupDetailValidation {
    void validate(ColorGroupDetailCreateDto createDto);
}
