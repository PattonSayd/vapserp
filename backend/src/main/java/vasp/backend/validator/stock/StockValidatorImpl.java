package vasp.backend.validator.stock;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.StockCreateDto;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.StockSubGroupService;

@Slf4j
@Component
public class StockValidatorImpl implements StockValidator {

    private final StockService stockService;
    private final StockSubGroupService stockSubGroupService;

    public StockValidatorImpl(StockService stockService,
                              StockSubGroupService stockSubGroupService) {
        this.stockService = stockService;
        this.stockSubGroupService = stockSubGroupService;
    }

    @Override
    public void validate(StockCreateDto createDto) {

        // Check for duplicate stock code
        if (stockService.checkStockByCode(createDto.code())) {
            log.error("Stock with code '{}' already exists", createDto.code());
            throw new AlreadyExistsException("Stock with code '" + createDto.code() + "' already exists");
        }



        // Validate main and sub group relationship
        if (createDto.subGroupId() != null) {
            if(createDto.mainGroupId() == null){
                log.error("Main group id required if SubGroup id provided");
                throw new ValidationException("Main group id required if SubGroup id provided '");
            }
        }
        // Validate main and sub group relationship
        if (createDto.subGroupId() != null) {
            if(!stockSubGroupService.checkMainGroupIdAndSubGroupId(createDto.mainGroupId(), createDto.subGroupId())){
                log.error("Main group id is not valid for the provided SubGroup id");
                throw new ValidationException("Main group id is not valid for the provided SubGroup id '");
            }
        }

        // Validate tracking options
        if(createDto.trackingPartialNumber() && createDto.serialNumberTracking()){
            log.error("Cannot enable both serial number tracking and partial number tracking");
            throw new ValidationException("Cannot enable both serial number tracking and partial number tracking");
        }

        // Validate color tracking requirements
        if (createDto.trackingByColor() && createDto.colorGroupId() == null) {
            log.error("Color group must be provided when tracking by color is enabled");
            throw new ValidationException("Color group must be provided when tracking by color is enabled");
        }

        // Validate size tracking requirements
        if (createDto.trackingBySize() && createDto.sizeGroupId() == null) {
            log.error("Size group must be provided when tracking by size is enabled");
            throw new ValidationException("Size group must be provided when tracking by size is enabled");
        }

        // Validate size tracking requirements
        if (!createDto.trackingBySize() && createDto.sizeGroupId() != null) {
            log.error("Size group must be provided when tracking by size is enabled");
            throw new ValidationException("Size group must be provided when tracking by size is enabled");
        }
    }
}
