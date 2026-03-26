package vasp.backend.validator.stock;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.manufacturer.ManufacturerDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.stock.ManufacturerService;
import vasp.backend.service.stock.StockCategoryService;

@Slf4j
@Component
public class StockCategoryValidatorImpl implements StockCategoryValidator {

    private final StockCategoryService stockCategoryService;

    public StockCategoryValidatorImpl(StockCategoryService stockCategoryService) {
        this.stockCategoryService = stockCategoryService;
    }


    @Override
    public void validate(String name) {
        if (stockCategoryService.checkByName(name)) {
            log.error("Stock Category with name '{}' already exists", name);
            throw new AlreadyExistsException("Stock Category with name '" + name + "' already exists");
        }
    }
}
