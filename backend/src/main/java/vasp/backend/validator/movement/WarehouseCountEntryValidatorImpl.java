package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryCreateDto;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryDetailsCreateDto;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.stock.StockService;

@Slf4j
@Component
public class WarehouseCountEntryValidatorImpl extends BaseValidator<WarehouseCountEntryCreateDto, WarehouseCountEntryDetailsCreateDto> {

    public WarehouseCountEntryValidatorImpl(StockService stockService) {
        super(stockService);
    }

    @Override
    public void validate(WarehouseCountEntryCreateDto incoming) {

        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new ValidationException("Details cannot be empty");
        }
        //Line Validation
        validateLineNumbers(
                incoming.details(),
                WarehouseCountEntryDetailsCreateDto::lineNumber
        );
        //Totals Validation
        validateSubTotals(incoming.details(), WarehouseCountEntryDetailsCreateDto::quantity,
                WarehouseCountEntryDetailsCreateDto::unitPrice, WarehouseCountEntryDetailsCreateDto::subTotal);

        //Net Validation
        validateNetTotals(incoming.details(), WarehouseCountEntryDetailsCreateDto::quantity,
                WarehouseCountEntryDetailsCreateDto::unitPrice, WarehouseCountEntryDetailsCreateDto::netAmount);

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
