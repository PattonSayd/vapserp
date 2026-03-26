package vasp.backend.dto.movement.summary;

import java.math.BigDecimal;
import java.util.UUID;

public record StockQuantitySummaryDto(UUID stockId,
                                      String stockName,
                                      UUID warehouseId,
                                      String warehouseName,
                                      BigDecimal balance) {
}
