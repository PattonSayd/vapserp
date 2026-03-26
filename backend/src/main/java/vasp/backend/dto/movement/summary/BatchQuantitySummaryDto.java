package vasp.backend.dto.movement.summary;


import java.math.BigDecimal;
import java.util.UUID;

public record BatchQuantitySummaryDto(
        UUID stockId,
        UUID warehouseId,
        String warehouseName,
        UUID batchId,
        String batchCode,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance
) {

}
