package vasp.backend.validator.stock.unit;

import vasp.backend.dto.stock.unit.StockUnitCreateDto;


public interface StockUnitValidator {
    void validate(StockUnitCreateDto createDto);
}
