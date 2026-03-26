package vasp.backend.dto.movement.summary;


import java.math.BigDecimal;
import java.util.UUID;

public record SerialNumberQuantitySummaryDto(
        UUID stockId,
        UUID warehouseId,
        String warehouseName,
        UUID serialNumberId,
        String serialNumber,
        BigDecimal totalIn,
        BigDecimal totalOut,
        BigDecimal balance
) {

}
