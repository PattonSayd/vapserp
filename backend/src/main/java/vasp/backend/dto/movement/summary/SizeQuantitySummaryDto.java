package vasp.backend.dto.movement.summary;

import java.math.BigDecimal;
import java.util.UUID;

public record SizeQuantitySummaryDto(
        UUID stockId,
        UUID warehouseId,
        String warehouseName,
        UUID sizeId,
        String sizeName,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance
) {
}

