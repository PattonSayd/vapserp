package vasp.backend.dto.stock.stockWarehouse;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockWarehouse;
import vasp.backend.entities.stock.Warehouse;

import java.util.UUID;

// Partial DTO for creating or updating StockWarehouse while creating the STOCK
public record StockWarehousePartialCreateDto(@NotEmptyOrNull UUID warehouseId, Long minLevel, Long maxLevel,
                                             boolean availableForOrder,
                                             boolean availableForSale,
                                             boolean availableForPurchase,
                                             boolean availableForReturn) {


    public static StockWarehouse toEntity(StockWarehousePartialCreateDto dto, Warehouse warehouse, Stock stock) {
        StockWarehouse sw = new StockWarehouse();
        sw.setMinLevel(dto.minLevel);
        sw.setMaxLevel(dto.maxLevel);
        sw.setWarehouse(warehouse);
        sw.setStock(stock);
        sw.setAvailableForOrder(dto.availableForOrder);
        sw.setAvailableForSale(dto.availableForSale);
        sw.setAvailableForPurchase(dto.availableForPurchase);
        sw.setAvailableForReturn(dto.availableForReturn);
        return sw;
    }

    public static StockWarehousePartialCreateDto fromEntity(StockWarehouse sw) {
        return new StockWarehousePartialCreateDto(sw.getWarehouse().getId(),
                sw.getMinLevel(),
                sw.getMaxLevel(),
                sw.isAvailableForOrder(),
                sw.isAvailableForSale(),
                sw.isAvailableForPurchase(),
                sw.isAvailableForReturn());
    }

}
