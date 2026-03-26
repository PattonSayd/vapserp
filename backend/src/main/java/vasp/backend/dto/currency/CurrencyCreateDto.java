package vasp.backend.dto.currency;


import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.math.BigDecimal;

public record CurrencyCreateDto(
        @NotEmptyOrNull
        @Size(min = 3, max = 3)
        String code,
        @NotEmptyOrNull
        @Size(min = 3, max = 100)
        String name,
        @Size(max = 10)
        String symbol,
        @NotNull
        BigDecimal exchangeRateToBase) {
}
