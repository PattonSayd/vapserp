package vasp.backend.validator.stock;

import vasp.backend.dto.stock.barcode.StockBarcodeCreateDto;


public interface StockBarcodeValidator {
    void validate(StockBarcodeCreateDto createDto);
}
