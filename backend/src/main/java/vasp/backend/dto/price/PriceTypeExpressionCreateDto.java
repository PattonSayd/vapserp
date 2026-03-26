package vasp.backend.dto.price;

import jakarta.validation.constraints.NotNull;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;

import java.math.BigDecimal;
import java.util.UUID;

public record PriceTypeExpressionCreateDto(
        @NotNull
        UUID ctPriceTypeId,
        @NotNull
        PriceTypeExpressionOperatorEnum operatorEnum,
        @NotNull
        BigDecimal value) {
}
