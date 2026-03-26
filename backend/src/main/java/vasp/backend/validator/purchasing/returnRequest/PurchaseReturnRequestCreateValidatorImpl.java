package vasp.backend.validator.purchasing.returnRequest;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.purchasing.returnRequest.PurchaseReturnRequestCreateDto;
import vasp.backend.dto.purchasing.returnRequest.PurchaseReturnRequestLineCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.*;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.employee.EmployeeService;
import vasp.backend.service.price.PriceTypeService;
import vasp.backend.service.purchasing.ClosingReasonService;
import vasp.backend.service.purchasing.PurchaseRequestService;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.UnitService;
import vasp.backend.service.stock.batch.BatchService;
import vasp.backend.validator.Validator;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Function;

@Slf4j
@Component
public class PurchaseReturnRequestCreateValidatorImpl implements Validator<PurchaseReturnRequestCreateDto> {
    protected static final double EPSILON = 0.0001;
    private final WarehouseService warehouseService;
    private final StockService stockService;
    private final UnitService unitService;
    private final ClosingReasonService closingReasonService;
    private final ProjectService projectService;
    private final ResponsibilityCenterService responsibilityCenterService;
    private final CustomerService customerService;
    private final BatchService batchService;
    private final CurrencyService currencyService;
    private final PriceTypeService priceTypeService;
    private final EmployeeService employeeService;

    public PurchaseReturnRequestCreateValidatorImpl(
            WarehouseService warehouseService,
            StockService stockService,
            UnitService unitService,
            PurchaseRequestService purchaseRequestService,
            ClosingReasonService closingReasonService,
            ProjectService projectService,
            ResponsibilityCenterService responsibilityCenterService, CustomerService customerService, BatchService batchService, CurrencyService currencyService, PriceTypeService priceTypeService, EmployeeService employeeService) {
        this.warehouseService = warehouseService;
        this.stockService = stockService;
        this.unitService = unitService;
        this.closingReasonService = closingReasonService;
        this.projectService = projectService;
        this.responsibilityCenterService = responsibilityCenterService;
        this.customerService = customerService;
        this.batchService = batchService;
        this.currencyService = currencyService;
        this.priceTypeService = priceTypeService;
        this.employeeService = employeeService;
    }

    @Override
    public void validate(PurchaseReturnRequestCreateDto dto) {
        // Validate document serial

        if (dto.deliveryDate() != null && dto.deliveryDate().isBefore(dto.date())) {
            throw new GeneralValidationException("Delivery date cannot be before document date.");
        }

        // Validate customer
        if (dto.supplierId() == null || !customerService.existsById(dto.supplierId())) {
            throw new NotFoundException("Supplier does not exist.");
        }
        // Validate warehouses
        if (dto.warehouseId() == null || !warehouseService.existsById(dto.warehouseId())) {
            throw new NotFoundException("Warehouse does not exist.");
        }

        //Line Validation
        dto.lines().forEach(this::validateLines);

        // Validate subtotals
        validateSubTotals(dto.lines(), PurchaseReturnRequestLineCreateDto::quantity, PurchaseReturnRequestLineCreateDto::unitPrice, PurchaseReturnRequestLineCreateDto::subTotal);
    }

    public void validateLines(PurchaseReturnRequestLineCreateDto line) {
            // Validate product
            validateStockTracking(line.productId(), line.quantity(), line.batchId(), line.colors(), line.sizes());

            // Validate unit
            if (line.unitId() == null || !unitService.existsById(line.unitId())) {
                throw new NotFoundException("Unit does not exist.");
            }

            // Validate quantity, unit price, amount
            if (line.quantity() == null || line.quantity() <= 0) {
                throw new GeneralValidationException("Quantity must be a positive number.");
            }
            if (line.unitPrice() == null || line.unitPrice() <= 0) {
                throw new GeneralValidationException("Unit price must be a positive number.");
            }
            if (line.subTotal() == null || line.subTotal() <= 0) {
                throw new GeneralValidationException("SubTotal must be a positive number.");
            }
            if (line.total() == null || line.total() <= 0) {
                throw new GeneralValidationException("Total must be a positive number.");
            }

            // Optional references
            if (line.priceTypeId() != null && !priceTypeService.existsById(line.priceTypeId())) {
                throw new NotFoundException("Purchase Request with id " + line.priceTypeId() + " does not exist.");
            }
            if (line.currencyId() != null && !currencyService.existsById(line.currencyId())) {
                throw new NotFoundException("Purchase Request with id " + line.currencyId() + " does not exist.");
            }
            if (line.batchId() != null && !batchService.existsById(line.batchId())) {
                throw new NotFoundException("Purchase Request with id " + line.batchId() + " does not exist.");
            }
            if (line.responsiblePersonId() != null && !employeeService.existsById(line.responsiblePersonId())) {
                throw new NotFoundException("Purchase Request with id " + line.responsiblePersonId() + " does not exist.");
            }
            if (line.closingReasonId() != null && !closingReasonService.existsById(line.closingReasonId())) {
                throw new NotFoundException("Closing Reason with id " + line.closingReasonId() + " does not exist.");
            }
            if (line.projectId() != null && !projectService.existsById(line.projectId())) {
                throw new NotFoundException("Project with id " + line.projectId() + " does not exist.");
            }
            if (line.responsibilityCenterId() != null && !responsibilityCenterService.existsById(line.responsibilityCenterId())) {
                throw new NotFoundException("Responsibility Center with id " + line.responsibilityCenterId() + " does not exist.");
            }
    }

    private void validateSubTotals(List<PurchaseReturnRequestLineCreateDto> details,
                                   Function<PurchaseReturnRequestLineCreateDto, Double> qtyExtractor,
                                   Function<PurchaseReturnRequestLineCreateDto, Double> priceExtractor,
                                   Function<PurchaseReturnRequestLineCreateDto, Double> subTotalExtractor) {
        for (PurchaseReturnRequestLineCreateDto d : details) {
            double expected = qtyExtractor.apply(d) * priceExtractor.apply(d);
            double actual = subTotalExtractor.apply(d);
            if (Math.abs(actual - expected) > EPSILON) {
                throw new ValidationException(String.format(
                        "Invalid subtotal: expected %.4f but got %.4f", expected, actual
                ));
            }
        }
    }

    /**
     * Validate stock tracking requirements based on its configuration.
     *
     * @param stockId  the ID of the stock item
     * @param quantity the quantity involved in the transaction
     * @param batchId  the batch ID if applicable
     * @param colors   the list of partial colors if applicable
     * @param sizes    the list of partial sizes if applicable
     */
    private void validateStockTracking(UUID stockId,
                                       Double quantity,
                                       UUID batchId,
                                       List<PartialColorCreateDto> colors,
                                       List<PartialSizeCreateDto> sizes) {
        Optional<StockDto> stockOpt = stockService.findDtoById(stockId);
        if (stockOpt.isEmpty())
            throw new ValidationException(String.format("Stock '%s' not found", stockId));


    }


}
