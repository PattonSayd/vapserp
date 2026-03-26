package vasp.backend.dto.currency;

import java.util.UUID;

public record CurrencyViewDto(
        UUID id,
        String code,
        String name,
        String symbol
) {
}
