package vasp.backend.validator.stock;

import vasp.backend.dto.stock.StockCreateDto;

public interface StockValidator {
    void validate(StockCreateDto createDto);
}
