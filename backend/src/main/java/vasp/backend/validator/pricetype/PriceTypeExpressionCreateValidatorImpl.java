package vasp.backend.validator.pricetype;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import vasp.backend.dto.price.PriceTypeExpressionCreateDto;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.price.PriceTypeExpressionService;
import vasp.backend.service.price.PriceTypeService;

import java.math.BigDecimal;

@RequiredArgsConstructor
@Slf4j
@Component
public class PriceTypeExpressionCreateValidatorImpl implements PriceTypeExpressionCreateValidator {

    @Autowired
    private PriceTypeService priceTypeService;
    @Autowired
    private PriceTypeExpressionService priceTypeExpressionService;

    @Override
    public void validate(PriceTypeExpressionCreateDto dto) {
        if (dto.ctPriceTypeId() == null) {
            throw new GeneralValidationException("ctPriceTypeId must not be null.");
        }
        if (!priceTypeService.existsById(dto.ctPriceTypeId())) {
            throw new NotFoundException("PriceType with ID " + dto.ctPriceTypeId() + " does not exist.");
        }
        if (dto.value().compareTo(BigDecimal.ZERO) < 0) {
            throw new GeneralValidationException("Value must be non-negative.");
        }
        if (dto.operatorEnum() == null) {
            throw new GeneralValidationException("OperatorEnum must not be null.");
        }
        if (dto.operatorEnum() == PriceTypeExpressionOperatorEnum.DIVISION && dto.value().compareTo(BigDecimal.ZERO) == 0) {
            throw new GeneralValidationException("Value must not be zero for DIVISION operator.");
        }
        if (dto.operatorEnum() == PriceTypeExpressionOperatorEnum.MULTIPLICATION && dto.value().compareTo(BigDecimal.ZERO) == 0) {
            throw new GeneralValidationException("Value must not be zero for MULTIPLICATION operator.");
        }

        if (priceTypeExpressionService.existsByCtPriceTypeIdAndOperator(dto.ctPriceTypeId(), dto.operatorEnum())) {
            throw new GeneralValidationException(
                    "Expression with operator '" + dto.operatorEnum() +
                            "' already exists for PriceType ID " + dto.ctPriceTypeId()
            );
        }
    }
}
