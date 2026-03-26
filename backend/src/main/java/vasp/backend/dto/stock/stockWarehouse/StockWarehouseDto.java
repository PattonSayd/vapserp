package vasp.backend.dto.stock.stockWarehouse;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.StockWarehouse;

public record StockWarehouseDto(NamedRef warehouse, Long minLevel, Long maxLevel,Boolean availableForOrder,Boolean availableForSale,Boolean availableForPurchase,Boolean availableForReturn) {

    public static StockWarehouseDto fromEntity(StockWarehouse sw) {
        return new StockWarehouseDto(
                new NamedRef(sw.getWarehouse().getId(),sw.getWarehouse().getName()),
                sw.getMinLevel(),
                sw.getMaxLevel(),
                sw.isAvailableForSale(),
                sw.isAvailableForOrder(),
                sw.isAvailableForPurchase(),
                sw.isAvailableForReturn());
    }

}
