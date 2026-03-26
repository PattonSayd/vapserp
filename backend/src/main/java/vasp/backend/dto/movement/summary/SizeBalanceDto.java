package vasp.backend.dto.movement.summary;

import java.math.BigDecimal;
import java.util.UUID;

public record SizeBalanceDto(
        UUID sizeId,
        String sizeName,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance
) {
}
