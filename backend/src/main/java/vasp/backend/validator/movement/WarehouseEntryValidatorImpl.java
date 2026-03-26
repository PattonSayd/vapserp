package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryCreateDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryDetailsCreateDto;
import vasp.backend.service.stock.StockService;

@Slf4j
@Component
public class WarehouseEntryValidatorImpl extends BaseValidator<WarehouseEntryCreateDto,
        WarehouseEntryDetailsCreateDto> implements WarehouseEntryValidator {

    public WarehouseEntryValidatorImpl(StockService stockService) {
        super(stockService);
    }

    @Override
    public void validate(WarehouseEntryCreateDto incoming) {

        validateDetails(incoming);
        //Line Validation
        validateLineNumbers(
                incoming.details(),
                WarehouseEntryDetailsCreateDto::lineNumber
        );
        //Totals Validation
        validateSubTotals(incoming.details(), WarehouseEntryDetailsCreateDto::quantity,
                WarehouseEntryDetailsCreateDto::unitPrice, WarehouseEntryDetailsCreateDto::subTotal);

        //Net Validation
        validateNetTotals(incoming.details(), WarehouseEntryDetailsCreateDto::quantity,
                WarehouseEntryDetailsCreateDto::unitPrice, WarehouseEntryDetailsCreateDto::netAmount);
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
