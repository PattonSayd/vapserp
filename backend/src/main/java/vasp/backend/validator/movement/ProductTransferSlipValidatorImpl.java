package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.productTransferSlip.ProductTransferSlipCreateDto;
import vasp.backend.dto.movement.productTransferSlip.ProductTransferSlipDetailsCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.movement.common.StockMovementService;
import vasp.backend.service.stock.StockService;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Slf4j
@Component
public class ProductTransferSlipValidatorImpl extends BaseValidator<ProductTransferSlipCreateDto, ProductTransferSlipDetailsCreateDto> {
    private final WarehouseService warehouseService;
    private final StockMovementService stockMovementService;

    public ProductTransferSlipValidatorImpl(WarehouseService warehouseService,
                                            StockMovementService stockMovementService,
                                            StockService stockService) {
        super(stockService);
        this.warehouseService = warehouseService;
        this.stockMovementService = stockMovementService;
    }

    @Override
    public void validate(ProductTransferSlipCreateDto incoming) {
        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new GeneralValidationException("Details cannot be empty");
        }
        // Line numbers
        validateLineNumbers(
                incoming.details(),
                ProductTransferSlipDetailsCreateDto::lineNumber // ✅ works fine
        );
        // Sub-totals and net totals
        validateSubTotals(incoming.details(), ProductTransferSlipDetailsCreateDto::quantity,
                ProductTransferSlipDetailsCreateDto::unitPrice, ProductTransferSlipDetailsCreateDto::subTotal);

        // Net totals
        validateNetTotals(incoming.details(), ProductTransferSlipDetailsCreateDto::quantity,
                ProductTransferSlipDetailsCreateDto::unitPrice, ProductTransferSlipDetailsCreateDto::netAmount);

        // Warehouses
        validateWarehouses(incoming);
        // Stock existence
        validateStockExistence(incoming.details());
        // Stock availability
        checkStockAvailability(incoming);
    }
/// Check
    private void checkStockAvailability(ProductTransferSlipCreateDto dto) {
        for (ProductTransferSlipDetailsCreateDto d : dto.details()) {
            BigDecimal availableStock = Optional.ofNullable(
                    stockMovementService.getAvailableStock(d.productId(), dto.warehouseId()).balance()
            ).orElse(BigDecimal.ZERO);

            BigDecimal requested = Optional.ofNullable(d.quantity()).orElse(BigDecimal.ZERO);
            boolean canBelowZero = stockService.findDtoById(d.productId())
                    .map(StockDto::canBelowZero)
                    .orElse(false);

            // if not allowed to go below zero and available < requested
            if (!canBelowZero && availableStock.compareTo(requested) < 0) {
                throw new GeneralValidationException(String.format(
                        "Insufficient stock for product ID %s in warehouse ID %s at line %d: available %s but requested %s",
                        d.productId(),
                        dto.warehouseId(),
                        d.lineNumber(),
                        availableStock.stripTrailingZeros().toPlainString(),
                        requested.stripTrailingZeros().toPlainString()
                ));
            }
        }
    }


    private void validateStockExistence(List<ProductTransferSlipDetailsCreateDto> details) {
        for (ProductTransferSlipDetailsCreateDto d : details) {
            if (!stockService.existsById(d.productId())) {
                throw new GeneralValidationException(String.format("Product with ID %s does not exist", d.productId()));
            }
        }
    }

    private void validateWarehouses(ProductTransferSlipCreateDto dto) {
        if (!warehouseService.existsById(dto.warehouseId())) {
            throw new GeneralValidationException(String.format("Warehouse with ID %s does not exist", dto.warehouseId()));
        }
    }
}
