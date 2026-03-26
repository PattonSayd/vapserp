package vasp.backend.validator.stock.size;

import vasp.backend.dto.stock.size.SizeGroupDetailCreateDto;

public interface SizeGroupDetailValidator {
    void validate(SizeGroupDetailCreateDto createDto);
}
