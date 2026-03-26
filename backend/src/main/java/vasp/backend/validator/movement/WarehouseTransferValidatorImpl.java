package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.warehouseTransfer.WarehouseTransferCreateDto;
import vasp.backend.dto.movement.warehouseTransfer.WarehouseTransferDetailsCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.movement.common.StockMovementService;
import vasp.backend.service.stock.StockService;

import java.math.BigDecimal;

@Slf4j
@Component
public class WarehouseTransferValidatorImpl extends BaseValidator<WarehouseTransferCreateDto, WarehouseTransferDetailsCreateDto> {
    private final WarehouseService warehouseService;
    private final StockMovementService stockMovementService;

    public WarehouseTransferValidatorImpl(WarehouseService warehouseService,
                                          StockMovementService stockMovementService,
                                          StockService stockService) {
        super(stockService);
        this.warehouseService = warehouseService;
        this.stockMovementService = stockMovementService;
    }

    @Override
    public void validate(WarehouseTransferCreateDto incoming) {
        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new GeneralValidationException("Details cannot be empty");
        }

        // Check for unique line numbers
        validateLineNumbers(
                incoming.details(),
                WarehouseTransferDetailsCreateDto::lineNumber
        );

        //Check Warehouses
        validateWarehouses(incoming);

        //Check Details
        incoming.details().forEach(det ->
                        validateStockTrackingWithBatch(det.productId(),
                                det.quantity(),
                                det.batchId(),
                                det.serialNumbers() != null ? det.serialNumbers().size() : 0,
                                det.colors(),
                                det.sizes()));
        // Check Stock Availability
        checkStockAvailability(incoming);
    }

    private void checkStockAvailability(WarehouseTransferCreateDto dto) {
        for (WarehouseTransferDetailsCreateDto d : dto.details()) {
            BigDecimal availableStock = stockMovementService
                    .getAvailableStock(d.productId(), dto.fromWarehouseId())
                    .balance();

            boolean canBelowZero = stockService.findDtoById(d.productId())
                    .map(StockDto::canBelowZero)
                    .orElse(false);

            // Proper BigDecimal comparison
            if (!canBelowZero && availableStock.compareTo(d.quantity()) < 0) {
                throw new GeneralValidationException(String.format(
                        "Insufficient stock for product ID %s in warehouse ID %s at line %d: available %s but requested %s",
                        d.productId(),
                        dto.fromWarehouseId(),
                        d.lineNumber(),
                        availableStock.stripTrailingZeros().toPlainString(),
                        d.quantity().stripTrailingZeros().toPlainString()
                ));
            }
        }
    }

    private void validateWarehouses(WarehouseTransferCreateDto dto) {
        if (dto.fromWarehouseId().equals(dto.toWarehouseId())) {
            throw new GeneralValidationException("From Warehouse and To Warehouse cannot be the same");
        }
        // Validate existence of warehouses
        if (!warehouseService.existsById(dto.fromWarehouseId())) {
            throw new GeneralValidationException(String.format("From Warehouse with ID %s does not exist", dto.fromWarehouseId()));
        }
        if (!warehouseService.existsById(dto.toWarehouseId())) {
            throw new GeneralValidationException(String.format("To Warehouse with ID %s does not exist", dto.toWarehouseId()));
        }
    }
}
