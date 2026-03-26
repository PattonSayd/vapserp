package vasp.backend.dto.price;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.enums.PriceCalculationType;

import java.time.Instant;

public record PriceTypeCreateDto(
        @NotEmptyOrNull
        String name,
        Instant expirationDate,
        boolean includeTax,
        PriceCalculationType calculationType,
        PriceTypeExpressionCreateDto expression) {
}
