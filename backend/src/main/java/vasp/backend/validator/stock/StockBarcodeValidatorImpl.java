package vasp.backend.validator.stock;


import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.barcode.StockBarcodeCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.stock.barcode.StockBarcodeService;

@RequiredArgsConstructor
@Slf4j
@Component
public class StockBarcodeValidatorImpl implements StockBarcodeValidator {

    private final StockBarcodeService stockBarcodeService;

    @Override
    public void validate(StockBarcodeCreateDto createDto) {
        if(stockBarcodeService.checkByCode(createDto.barcode())){
            throw new AlreadyExistsException("Barcode already exists");
        }
    }
}
