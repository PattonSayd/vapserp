package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.warehouseCountExit.WarehouseCountExitCreateDto;
import vasp.backend.dto.movement.warehouseCountExit.WarehouseCountExitDetailsCreateDto;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.stock.StockService;

@Slf4j
@Component
public class WarehouseCountExitValidatorImpl extends BaseValidator<WarehouseCountExitCreateDto, WarehouseCountExitDetailsCreateDto> {

    public WarehouseCountExitValidatorImpl(StockService stockService) {
        super(stockService);
    }

    @Override
    public void validate(WarehouseCountExitCreateDto incoming) {

        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new ValidationException("Details cannot be empty");
        }
        //Line Validation
        validateLineNumbers(
                incoming.details(),
                WarehouseCountExitDetailsCreateDto::lineNumber
        );
        //Totals Validation
        validateSubTotals(incoming.details(), WarehouseCountExitDetailsCreateDto::quantity,
                WarehouseCountExitDetailsCreateDto::unitPrice, WarehouseCountExitDetailsCreateDto::subTotal);

        //Net Validation
        validateNetTotals(incoming.details(), WarehouseCountExitDetailsCreateDto::quantity,
                WarehouseCountExitDetailsCreateDto::unitPrice, WarehouseCountExitDetailsCreateDto::netAmount);

        //Check Details
        incoming.details().forEach(det ->
                validateStockTrackingWithBatch(det.productId(),
                        det.quantity(),
                        det.batchId(),
                        det.serialNumbers() != null ? det.serialNumbers().size() : 0,
                        det.colors(),
                        det.sizes())
        );
    }
}
