package vasp.backend.dto.movement.summary;

import java.math.BigDecimal;
import java.util.UUID;

public record ColorBalanceDto(
        UUID colorId,
        String colorName,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance) {
}
