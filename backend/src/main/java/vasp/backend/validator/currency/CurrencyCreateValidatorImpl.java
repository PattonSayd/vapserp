package vasp.backend.validator.currency;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import vasp.backend.dto.currency.CurrencyCreateDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.CurrencyService;
import vasp.backend.validator.Validator;

import java.math.BigDecimal;

@RequiredArgsConstructor
@Slf4j
@Component
public class CurrencyCreateValidatorImpl implements Validator<CurrencyCreateDto> {
    @Autowired
    private CurrencyService currencyService;

    @Override
    public void validate(CurrencyCreateDto dto) {
        if (dto.code() == null || dto.code().isBlank()) {
            throw new GeneralValidationException("Currency code must not be empty.");
        }
        if (dto.exchangeRateToBase() == null || dto.exchangeRateToBase().compareTo(BigDecimal.ZERO) <= 0) {
            throw new GeneralValidationException("Exchange rate to base must be a positive number.");
        }
        if (currencyService.existsByCode(dto.code())) {
            throw new GeneralValidationException("Currency with code " + dto.code() + " already exists.");
        }
    }
}
