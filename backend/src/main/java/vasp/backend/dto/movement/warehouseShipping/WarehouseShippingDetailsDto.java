package vasp.backend.dto.movement.warehouseShipping;

import vasp.backend.dto.common.NameIdCode;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovementLine;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

public record WarehouseShippingDetailsDto(
        Integer lineNumber,
        NameIdCode product,
        BigDecimal quantity,
        NamedRef stockUnit,
        BigDecimal unitPrice,
        BigDecimal subTotal,
        BigDecimal netAmount,
        NamedRef fromWarehouse,
        NamedRef toWarehouse,
        NamedRef shippingWarehouse,
        Boolean isDelivered,
        LocalDate deliveredDate,
        List<NamedRef> serialNumberList,
        List<NamedRef> sizeList,
        List<NamedRef> colorList
) {
    public static WarehouseShippingDetailsDto fromEntity(StockMovementLine movement,
                                                         List<NamedRef> colors,
                                                         List<NamedRef> sizes,
                                                         List<NamedRef> serials) {
        return new WarehouseShippingDetailsDto(
                movement.getLineNumber(),
                movement.getStock() != null ? new NameIdCode(movement.getStock().getId(), movement.getStock().getCode(), movement.getStock().getName()) : null,
                movement.getQuantity(),
                movement.getUnit() != null && movement.getUnit().getUnit() != null ? new NamedRef(movement.getUnit().getId(), movement.getUnit().getUnit().getCode()) : null,
                movement.getUnitPrice(),
                movement.getSubTotal(),
                movement.getNetAmount(),
                movement.getFromWarehouse() != null ? new NamedRef(movement.getFromWarehouse().getId(), movement.getFromWarehouse().getName()) : null,
                movement.getToWarehouse() != null ? new NamedRef(movement.getToWarehouse().getId(), movement.getToWarehouse().getName()) : null,
                movement.getShippingWarehouse() != null ? new NamedRef(movement.getShippingWarehouse().getId(), movement.getShippingWarehouse().getName()) : null,
                movement.isDelivered(),
                movement.getDeliveryDate(),
                colors, sizes, serials
        );
    }
}
