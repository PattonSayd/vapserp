package vasp.backend.dto.movement.summary;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public record StockSizeGroupBalanceDto(
        UUID stockId,
        String stockName,
        UUID warehouseId,
        String warehouseName,
        UUID sizeGroupId,
        String sizeGroupName,
        List<SizeBalanceDto> sizes,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance
) {
}
