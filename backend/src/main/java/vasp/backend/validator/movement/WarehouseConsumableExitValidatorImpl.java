package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitCreateDto;
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitDetailsCreateDto;
import vasp.backend.service.stock.StockService;

@Slf4j
@Component
public class WarehouseConsumableExitValidatorImpl extends BaseValidator<WarehouseConsumableExitCreateDto, WarehouseConsumableExitDetailsCreateDto> {

    public WarehouseConsumableExitValidatorImpl(StockService stockService) {
        super(stockService);
    }

    @Override
    public void validate(WarehouseConsumableExitCreateDto incoming) {

        //Validate empty details
        validateDetails(incoming);
        //Line Validation
        validateLineNumbers(
                incoming.details(),
                WarehouseConsumableExitDetailsCreateDto::lineNumber
        );
        //Totals Validation
        validateSubTotals(incoming.details(), WarehouseConsumableExitDetailsCreateDto::quantity,
                WarehouseConsumableExitDetailsCreateDto::unitPrice, WarehouseConsumableExitDetailsCreateDto::subTotal);

        //Net Validation
        validateNetTotals(incoming.details(), WarehouseConsumableExitDetailsCreateDto::quantity,
                WarehouseConsumableExitDetailsCreateDto::unitPrice, WarehouseConsumableExitDetailsCreateDto::netAmount);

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
