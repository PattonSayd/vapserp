package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingCreateDto;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingDetailsCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.movement.common.StockMovementService;
import vasp.backend.service.stock.StockService;

import java.math.BigDecimal;
import java.util.List;

@Slf4j
@Component
public class WarehouseShippingValidatorImpl extends BaseValidator<WarehouseShippingCreateDto, WarehouseShippingDetailsCreateDto> {
    private final WarehouseService warehouseService;
    private final StockMovementService stockMovementService;

    public WarehouseShippingValidatorImpl(WarehouseService warehouseService, StockMovementService stockMovementService, StockService stockService) {
        super(stockService);

        this.warehouseService = warehouseService;
        this.stockMovementService = stockMovementService;
    }

    @Override
    public void validate(WarehouseShippingCreateDto incoming) {
        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new GeneralValidationException("Details cannot be empty");
        }

        validateLineNumbers(
                incoming.details(),
                WarehouseShippingDetailsCreateDto::lineNumber // ✅ works fine
        );
        validateSubTotals(incoming.details(), WarehouseShippingDetailsCreateDto::quantity,
                WarehouseShippingDetailsCreateDto::unitPrice, WarehouseShippingDetailsCreateDto::subTotal);

        validateNetTotals(incoming.details(), WarehouseShippingDetailsCreateDto::quantity,
                WarehouseShippingDetailsCreateDto::unitPrice, WarehouseShippingDetailsCreateDto::netAmount);
        validateWarehouses(incoming);
        validateStockExistence(incoming.details());
        checkStockAvailability(incoming);
    }

    private void checkStockAvailability(WarehouseShippingCreateDto dto) {
        for (WarehouseShippingDetailsCreateDto d : dto.details()) {
            BigDecimal availableStock = stockMovementService
                    .getAvailableStock(d.productId(), dto.fromWarehouseId())
                    .balance();

            boolean canBelowZero = stockService.findDtoById(d.productId())
                    .map(StockDto::canBelowZero)
                    .orElse(false);

            // Compare using BigDecimal.compareTo()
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


    private void validateStockExistence(List<WarehouseShippingDetailsCreateDto> details) {
        for (WarehouseShippingDetailsCreateDto d : details) {
            if (!stockService.existsById(d.productId())) {
                throw new GeneralValidationException(String.format("Product with ID %s does not exist", d.productId()));
            }
        }
    }

    private void validateWarehouses(WarehouseShippingCreateDto dto) {
        if (dto.fromWarehouseId().equals(dto.toWarehouseId())) {
            throw new GeneralValidationException("Source Warehouse and Target Warehouse cannot be the same");
        }
        // Validate existence of warehouses
        if (!warehouseService.existsById(dto.fromWarehouseId())) {
            throw new GeneralValidationException(String.format("Source Warehouse with ID %s does not exist", dto.fromWarehouseId()));
        }
        if (!warehouseService.existsById(dto.toWarehouseId())) {
            throw new GeneralValidationException(String.format("Target Warehouse with ID %s does not exist", dto.toWarehouseId()));
        }
        if (!warehouseService.existsById(dto.shippingWarehouseId())) {
            throw new GeneralValidationException(String.format("Shipping Warehouse with ID %s does not exist", dto.toWarehouseId()));
        }
    }
}
