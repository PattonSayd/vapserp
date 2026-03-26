package vasp.backend.validator.purchasing.interWarehouseOrder;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.purchasing.interWarehouseOrder.InterWarehouseOrderCreateDto;
import vasp.backend.dto.purchasing.interWarehouseOrder.InterWarehouseOrderLineCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.*;
import vasp.backend.service.purchasing.ClosingReasonService;
import vasp.backend.service.purchasing.PurchaseRequestService;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.UnitService;
import vasp.backend.validator.Validator;
import vasp.backend.validator.movement.BaseValidator;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Slf4j
@Component
public class InterWarehouseOrderCreateValidatorImpl extends BaseValidator<InterWarehouseOrderCreateDto, InterWarehouseOrderLineCreateDto> implements Validator<InterWarehouseOrderCreateDto> {

    protected static final double EPSILON = 0.0001;
    private final WarehouseService warehouseService;
    private final StockService stockService;
    private final UnitService unitService;
    private final PurchaseRequestService purchaseRequestService;
    private final ClosingReasonService closingReasonService;
    private final ProjectService projectService;
    private final ResponsibilityCenterService responsibilityCenterService;

    public InterWarehouseOrderCreateValidatorImpl(
            WarehouseService warehouseService,
            StockService stockService,
            UnitService unitService,
            PurchaseRequestService purchaseRequestService,
            ClosingReasonService closingReasonService,
            ProjectService projectService,
            ResponsibilityCenterService responsibilityCenterService) {
        super(stockService);
        this.warehouseService = warehouseService;
        this.stockService = stockService;
        this.unitService = unitService;
        this.purchaseRequestService = purchaseRequestService;
        this.closingReasonService = closingReasonService;
        this.projectService = projectService;
        this.responsibilityCenterService = responsibilityCenterService;
    }

    @Override
    public void validate(InterWarehouseOrderCreateDto dto) {
        // Validate document serial

        if (dto.deliveryDate() != null && dto.deliveryDate().isBefore(dto.date())) {
            throw new GeneralValidationException("Delivery date cannot be before document date.");
        }

        //Line Validation
        validateLineNumbers(
                dto.lines(),
                InterWarehouseOrderLineCreateDto::lineNo
        );

        // Validate warehouses
        if (dto.fromWarehouseId() == null || !warehouseService.existsById(dto.fromWarehouseId())) {
            throw new NotFoundException("From warehouse does not exist.");
        }
        if (dto.toWarehouseId() == null || !warehouseService.existsById(dto.toWarehouseId())) {
            throw new NotFoundException("To warehouse does not exist.");
        }
        if (dto.fromWarehouseId().equals(dto.toWarehouseId())) {
            throw new GeneralValidationException("From and To warehouse cannot be the same.");
        }

        validateLines(dto.lines());
        validateLineNumbers(dto.lines(), InterWarehouseOrderLineCreateDto::lineNo);
    }

    private void validateLines(List<InterWarehouseOrderLineCreateDto> lines) {
        for (var line : lines) {


            // Validate product
            validateStockTracking(line.productId(), BigDecimal.valueOf(line.quantity()), line.colors(), line.sizes());

            // Validate unit
            if (line.unitId() == null || !unitService.existsById(line.unitId())) {
                throw new NotFoundException("Unit does not exist.");
            }
            // Validate quantity, unit price, amount
            if (line.quantity() <= 0) {
                throw new GeneralValidationException("Quantity must be a positive number.");
            }
            if (line.unitPrice() == null || line.unitPrice() <= 0) {
                throw new GeneralValidationException("Unit price must be a positive number.");
            }
            if (line.amount() == null || line.amount() <= 0) {
                throw new GeneralValidationException("Amount must be a positive number.");
            }

            // Optional references
            if (line.purchaseRequestId() != null && !purchaseRequestService.existsById(line.purchaseRequestId())) {
                throw new NotFoundException("Purchase Request with id " + line.purchaseRequestId() + " does not exist.");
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
    }

    private void validateStockTracking(UUID stockId,
                                       BigDecimal quantity,
                                       List<PartialColorCreateDto> colors,
                                       List<PartialSizeCreateDto> sizes) {

        Optional<StockDto> stockOpt = stockService.findDtoById(stockId);
        if (stockOpt.isEmpty()) {
            throw new ValidationException(String.format("Stock '%s' not found", stockId));
        }

    }

}

