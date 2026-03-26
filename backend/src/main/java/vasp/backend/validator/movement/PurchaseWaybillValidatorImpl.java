package vasp.backend.validator.movement;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.movement.purchaseWaybill.PurchaseWaybillCreateDto;
import vasp.backend.dto.movement.purchaseWaybill.PurchaseWaybillDetailsCreateDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.CurrencyService;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.movement.common.StockMovementService;
import vasp.backend.service.stock.StockService;

import java.util.List;
import java.util.Optional;

@Slf4j
@Component
public class PurchaseWaybillValidatorImpl extends BaseValidator<PurchaseWaybillCreateDto, PurchaseWaybillDetailsCreateDto> {
    private final WarehouseService warehouseService;
    private final StockMovementService stockMovementService;
    private final CustomerService customerService;
    private final CurrencyService currencyService;

    public PurchaseWaybillValidatorImpl(WarehouseService warehouseService,
                                        StockMovementService stockMovementService,
                                        CustomerService customerService,
                                        CurrencyService currencyService,
                                        StockService stockService) {
        super(stockService);
        this.warehouseService = warehouseService;
        this.stockMovementService = stockMovementService;
        this.customerService = customerService;
        this.currencyService = currencyService;
    }

    @Override
    public void validate(PurchaseWaybillCreateDto incoming) {
        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new GeneralValidationException("Details cannot be empty");
        }

        validateLineNumbers(
                incoming.details(),
                PurchaseWaybillDetailsCreateDto::lineNumber // ✅ works fine
        );
        validateSubTotals(incoming.details(), PurchaseWaybillDetailsCreateDto::quantity,
                PurchaseWaybillDetailsCreateDto::unitPrice, PurchaseWaybillDetailsCreateDto::subTotal);

        validateNetTotals(incoming.details(), PurchaseWaybillDetailsCreateDto::quantity,
                PurchaseWaybillDetailsCreateDto::unitPrice, PurchaseWaybillDetailsCreateDto::netAmount);

        validateWarehouses(incoming.details());
        validateStockExistence(incoming.details());
        validateAccount(incoming);
        validateBranch(incoming);
        validateCurrency(incoming);
    }

    private void validateBranch(PurchaseWaybillCreateDto incoming) {
        Optional<CustomerDto> customer = customerService.findDtoById(incoming.accountId());
        if (customer.isPresent()) {
            boolean chainOfStore = customer.get().chainOfStores();
            if (chainOfStore && incoming.branchId() == null) {
                throw new GeneralValidationException("Store Branch cannot be blank if Customer is chain of stores.");
            }
        }
    }

    private void validateCurrency(PurchaseWaybillCreateDto incoming) {
        if (!currencyService.existsCurrencyById(incoming.currencyId())) {
            throw new GeneralValidationException(String.format("Currency with ID %s does not exist", incoming.currencyId()));
        }
    }

    private void validateAccount(PurchaseWaybillCreateDto incoming) {
        if (!customerService.existsById(incoming.accountId())) {
            throw new GeneralValidationException(String.format("Account (Customer) with ID %s does not exist", incoming.accountId()));
        }
    }


    private void validateStockExistence(List<PurchaseWaybillDetailsCreateDto> details) {
        for (PurchaseWaybillDetailsCreateDto d : details) {
            if (!stockService.existsById(d.productId())) {
                throw new GeneralValidationException(String.format("Product with ID %s does not exist", d.productId()));
            }
        }
    }

    private void validateWarehouses(List<PurchaseWaybillDetailsCreateDto> details) {
        for (PurchaseWaybillDetailsCreateDto d : details) {
            if (!warehouseService.existsById(d.toWarehouseId())) {
                throw new GeneralValidationException(String.format("To Warehouse with ID %s does not exist", d.toWarehouseId()));
            }
        }
    }
}
