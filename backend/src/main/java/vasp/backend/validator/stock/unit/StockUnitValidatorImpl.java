package vasp.backend.validator.stock.unit;


import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.unit.StockUnitCreateDto;
import vasp.backend.dto.stock.unit.StockUnitDto;
import vasp.backend.service.stock.StockUnitService;

import java.math.BigDecimal;
import java.util.Objects;

@Slf4j
@Component
public class StockUnitValidatorImpl implements StockUnitValidator {

    public StockUnitValidatorImpl() {

    }
    @Override
    public void validate(StockUnitCreateDto createDto) {
            if(createDto.mainUnit() && !createDto.coefficient().equals(BigDecimal.valueOf(1.0))){
                log.error("Coefficient must be 1.0 for main unit");
                throw new IllegalArgumentException("Coefficient must be 1.0 for main unit");
            }
    }
}
