package vasp.backend.validator.purchasing.purchaseRequest;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.request.PurchaseRequestCreateDetailDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestCreateDto;
import vasp.backend.enums.purchasing.ItemtypeEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.*;
import vasp.backend.service.purchasing.ClosingReasonService;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.StockUnitService;
import vasp.backend.service.stock.UnitService;
import vasp.backend.validator.movement.BaseValidator;

@Slf4j
@Component
public class PurchaseRequestCreateValidatorImpl extends BaseValidator<PurchaseRequestCreateDto, PurchaseRequestCreateDetailDto> {
    private final ClosingReasonService closingReasonService;
    private final ProjectService projectService;
    private final ResponsibilityCenterService responsibilityCenterService;
    private final StockUnitService stockUnitService;

    public PurchaseRequestCreateValidatorImpl(
            StockService stockService,
            UnitService unitService,
            ClosingReasonService closingReasonService,
            ProjectService projectService,
            ResponsibilityCenterService responsibilityCenterService,
            StockUnitService stockUnitService) {
        super(stockService);
        this.closingReasonService = closingReasonService;
        this.projectService = projectService;
        this.responsibilityCenterService = responsibilityCenterService;
        this.stockUnitService = stockUnitService;
    }


    @Override
    public void validate(PurchaseRequestCreateDto dto) {

        //Line Validation
        validateLineNumbers(
                dto.details(),
                PurchaseRequestCreateDetailDto::lineNumber
        );
        //Line Validation
        dto.details().forEach(this::validateLines);
    }

    public void validateLines(PurchaseRequestCreateDetailDto  line) {
        // Validate each line
            // Check if item is valid based on item type
            if(line.itemType() == ItemtypeEnum.STOCK){
                //stock validation
                validateStockTrackingWithBatch(line.itemId(), line.quantity(), line.batchId(),null, line.colors(), line.sizes());
                //check stock unit
                if(!stockUnitService.existByUnitId(line.unitId())){
                    throw new NotFoundException("Unit not found: " + line.unitId());
                };
            }

            if(line.isConfirmed() && line.approverUserId() == null ){
                throw new ValidationException("Approver user must be provided when the line is confirmed.");
            }

            if ( line.closingReasonId() != null && !closingReasonService.existsById(line.closingReasonId())) {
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
