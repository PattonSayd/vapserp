package vasp.backend.dto.movement.summary;

import java.math.BigDecimal;
import java.util.UUID;

public record ColorQuantitySummaryDto(
        UUID stockId,
        UUID warehouseId,
        String warehouseName,
        UUID colorId,
        String colorName,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance
) { }

