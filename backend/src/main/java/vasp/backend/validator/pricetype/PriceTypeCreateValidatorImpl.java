package vasp.backend.validator.pricetype;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import vasp.backend.dto.price.PriceTypeCreateDto;
import vasp.backend.enums.PriceCalculationType;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.price.PriceTypeService;

@RequiredArgsConstructor
@Slf4j
@Component
public class PriceTypeCreateValidatorImpl implements PriceTypeCreateValidator {

    @Autowired
    private PriceTypeService priceTypeService;


    @Override
    public void validate(PriceTypeCreateDto dto) {
        if (dto.calculationType() == PriceCalculationType.FORMULA) {
            if (dto.expression() == null) {
                throw new GeneralValidationException("Expression must be provided for FORMULA calculation type");
            }
            if (dto.expression().ctPriceTypeId() == null) {
                throw new GeneralValidationException("CtPriceType cannot be null or empty for FORMULA calculation type");
            }
            if (!priceTypeService.existsById(dto.expression().ctPriceTypeId())) {
                throw new NotFoundException("CtPriceType with ID " + dto.expression().ctPriceTypeId() + " does not exist");
            }
        }
        if (dto.calculationType() == PriceCalculationType.MANUAL && dto.expression() != null) {
            throw new GeneralValidationException("Expression must be null for non-FORMULA calculation types");
        }
    }
}
