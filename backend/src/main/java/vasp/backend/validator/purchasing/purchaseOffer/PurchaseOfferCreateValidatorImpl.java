package vasp.backend.validator.purchasing.purchaseOffer;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.purchaseOffer.PurchaseOfferCreateDetailDto;
import vasp.backend.dto.purchasing.purchaseOffer.PurchaseOfferCreateDto;
import vasp.backend.enums.purchasing.ItemtypeEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.ProjectService;
import vasp.backend.service.ResponsibilityCenterService;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.StockUnitService;
import vasp.backend.service.stock.UnitService;
import vasp.backend.validator.movement.BaseValidator;

@Slf4j
@Component
public class PurchaseOfferCreateValidatorImpl extends BaseValidator<PurchaseOfferCreateDto, PurchaseOfferCreateDetailDto> {
    private final UnitService unitService;
    private final ProjectService projectService;
    private final ResponsibilityCenterService responsibilityCenterService;
    private final StockUnitService stockUnitService;

    public PurchaseOfferCreateValidatorImpl(
            StockService stockService,
            UnitService unitService,
            ProjectService projectService,
            ResponsibilityCenterService responsibilityCenterService,
            StockUnitService stockUnitService) {
        super(stockService);
        this.unitService = unitService;
        this.projectService = projectService;
        this.responsibilityCenterService = responsibilityCenterService;
        this.stockUnitService = stockUnitService;
    }


    @Override
    public void validate(PurchaseOfferCreateDto dto) {

        //Line Validation
        validateLineNumbers(
                dto.details(),
                PurchaseOfferCreateDetailDto::lineNumber
        );

        //TODO:hasan will fix tax validation
//        validateTaxTotals(dto.details(),
//                PurchaseOfferCreateDetailDto::quantity,
//                PurchaseOfferCreateDetailDto::unitPrice,
//                PurchaseOfferCreateDetailDto::discount,
//                PurchaseOfferCreateDetailDto::promotionAmount,
//                PurchaseOfferCreateDetailDto::giftAmount,
//                PurchaseOfferCreateDetailDto::vatTypeId,
//                PurchaseOfferCreateDetailDto::vatAmount,
//                PurchaseOfferCreateDetailDto::exciseTaxTypeId,
//                PurchaseOfferCreateDetailDto::exciseTaxAmount,
//                PurchaseOfferCreateDetailDto::itemId,
//                PurchaseOfferCreateDetailDto::roadTaxAmount,
//                PurchaseOfferCreateDetailDto::subTotal,
//                PurchaseOfferCreateDetailDto::netAmount,
//                PurchaseOfferCreateDetailDto::omvTaxType,
//                PurchaseOfferCreateDetailDto::omvTaxAmount,
//
//
//
//                );
        //Line Validation
        dto.details().forEach(this::validateLines);
    }

    public void validateLines(PurchaseOfferCreateDetailDto  line) {
        // Validate each line
            // Check if item is valid based on item type
            if(line.itemType() == ItemtypeEnum.STOCK){
                //stock validation
                validateStockTrackingWithSizeSerialAndColors(line.itemId(), line.quantity(),null, line.colors(), line.sizes());
                //check stock unit
                stockUnitService.findDtoById(line.unitId()).orElseThrow(() -> new NotFoundException("Unit not found: " + line.unitId()));
            }

            if(line.isConfirmed() && line.approverUserId() == null ){
                throw new ValidationException("Approver user must be provided when the line is confirmed.");
            }
            // Validate unit
            if(!unitService.existsById(line.unitId())){
                throw new NotFoundException("Stock unit does not exist.");
            };

            if (line.projectId() != null && !projectService.existsById(line.projectId())) {
                throw new NotFoundException("Project with id " + line.projectId() + " does not exist.");
            }
            if (line.responsibilityCenterId() != null && !responsibilityCenterService.existsById(line.responsibilityCenterId())) {
                throw new NotFoundException("Responsibility Center with id " + line.responsibilityCenterId() + " does not exist.");
            }
    }
}
