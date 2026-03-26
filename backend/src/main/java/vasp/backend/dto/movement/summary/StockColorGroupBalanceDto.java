package vasp.backend.dto.movement.summary;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public record StockColorGroupBalanceDto(
        UUID stockId,
        String stockName,
        UUID warehouseId,
        String warehouseName,
        UUID colorGroupId,
        String colorGroupName,
        List<ColorBalanceDto> colors,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance) {
}
