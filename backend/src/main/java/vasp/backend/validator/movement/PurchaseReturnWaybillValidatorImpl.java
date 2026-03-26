package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.movement.purchaseReturnWaybill.PurchaseReturnWaybillCreateDto;
import vasp.backend.dto.movement.purchaseReturnWaybill.PurchaseReturnWaybillDetailsCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.CurrencyService;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.movement.common.StockMovementService;
import vasp.backend.service.stock.StockService;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Slf4j
@Component
public class PurchaseReturnWaybillValidatorImpl extends BaseValidator<PurchaseReturnWaybillCreateDto, PurchaseReturnWaybillDetailsCreateDto> {

    private final WarehouseService warehouseService;
    private final StockMovementService stockMovementService;
    private final CustomerService customerService;
    private final CurrencyService currencyService;

    public PurchaseReturnWaybillValidatorImpl(WarehouseService warehouseService,
                                              StockMovementService stockMovementService,
                                              CustomerService customerService, CurrencyService currencyService,
                                              StockService stockService) {
        super(stockService);
        this.warehouseService = warehouseService;
        this.stockMovementService = stockMovementService;
        this.customerService = customerService;
        this.currencyService = currencyService;
    }

    @Override
    public void validate(PurchaseReturnWaybillCreateDto incoming) {
        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new ValidationException("Details cannot be empty");
        }

        validateLineNumbers(
                incoming.details(),
                PurchaseReturnWaybillDetailsCreateDto::lineNumber // ✅ works fine
        );
        validateSubTotals(incoming.details(), PurchaseReturnWaybillDetailsCreateDto::quantity,
                PurchaseReturnWaybillDetailsCreateDto::unitPrice, PurchaseReturnWaybillDetailsCreateDto::subTotal);

        validateNetTotals(incoming.details(), PurchaseReturnWaybillDetailsCreateDto::quantity,
                PurchaseReturnWaybillDetailsCreateDto::unitPrice, PurchaseReturnWaybillDetailsCreateDto::netAmount);

        validateBranch(incoming);
        validateCurrency(incoming);
        validateAccount(incoming);
        validateWarehouses(incoming.details());
        checkStockAvailability(incoming);
        validateStockExistence(incoming.details());

    }

    private void validateBranch(PurchaseReturnWaybillCreateDto incoming) {
        Optional<CustomerDto> customer = customerService.findDtoById(incoming.accountId());
        if (customer.isPresent()) {
            boolean chainOfStore = customer.get().chainOfStores();
            if (chainOfStore && incoming.branchId() == null) {
                throw new GeneralValidationException("Store Branch cannot be blank if Customer is chain of stores.");
            }
        }
    }

    private void validateCurrency(PurchaseReturnWaybillCreateDto incoming) {
        if (!currencyService.existsCurrencyById(incoming.currencyId())) {
            throw new GeneralValidationException(String.format("Currency with ID %s does not exist", incoming.currencyId()));
        }
    }

    private void validateAccount(PurchaseReturnWaybillCreateDto incoming) {
        if (!customerService.existsById(incoming.accountId())) {
            throw new GeneralValidationException(String.format("Account (Customer) with ID %s does not exist", incoming.accountId()));
        }
    }

    private void checkStockAvailability(PurchaseReturnWaybillCreateDto dto) {
        for (PurchaseReturnWaybillDetailsCreateDto d : dto.details()) {
            BigDecimal availableStock = stockMovementService
                    .getAvailableStock(d.productId(), d.fromWarehouseId())
                    .balance();

            boolean canBelowZero = stockService.findDtoById(d.productId())
                    .map(StockDto::canBelowZero)
                    .orElse(false);
            // compareTo returns -1 if availableStock < d.quantity()
            if (!canBelowZero && availableStock.compareTo(d.quantity()) < 0) {
                throw new GeneralValidationException(String.format(
                        "Insufficient stock for product ID %s in warehouse ID %s at line %d: available %s but requested %s",
                        d.productId(),
                        d.fromWarehouseId(),
                        d.lineNumber(),
                        availableStock.stripTrailingZeros().toPlainString(),
                        d.quantity().stripTrailingZeros().toPlainString()
                ));
            }
        }
    }


    private void validateStockExistence(List<PurchaseReturnWaybillDetailsCreateDto> details) {
        for (PurchaseReturnWaybillDetailsCreateDto d : details) {
            if (!stockService.existsById(d.productId())) {
                throw new GeneralValidationException(String.format("Product with ID %s does not exist", d.productId()));
            }
        }
    }

    private void validateWarehouses(List<PurchaseReturnWaybillDetailsCreateDto> details) {
        for (PurchaseReturnWaybillDetailsCreateDto d : details) {
            if (!warehouseService.existsById(d.fromWarehouseId())) {
                throw new GeneralValidationException(String.format("To Warehouse with ID %s does not exist", d.fromWarehouseId()));
            }
        }
    }
}
