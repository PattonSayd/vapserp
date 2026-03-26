package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitCreateDto;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitDetailsCreateDto;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.stock.StockService;

@Slf4j
@Component
public class WarehouseExitValidatorImpl extends BaseValidator<WarehouseExitCreateDto, WarehouseExitDetailsCreateDto> {

    public WarehouseExitValidatorImpl(StockService stockService) {
        super(stockService);
    }

    @Override
    public void validate(WarehouseExitCreateDto incoming) {
        //TODO: CHECK ODD ONLY STOCKS
        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new ValidationException("Details cannot be empty");
        }
    }
}
