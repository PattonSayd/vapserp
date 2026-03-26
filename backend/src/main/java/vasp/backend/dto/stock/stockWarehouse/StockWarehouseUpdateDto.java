package vasp.backend.dto.stock.stockWarehouse;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record StockWarehouseUpdateDto(@Schema(type = "UUID", description = "id")
                                      JsonNullable<UUID> id,
                                      @Schema(type = "UUID", description = "minLevel")
                                      JsonNullable<Long> minLevel,
                                      @Schema(type = "UUID", description = "maxLevel")
                                      JsonNullable<Long> maxLevel,
                                      @Schema(type = "boolean", description = "availableForOrder")
                                      JsonNullable<Boolean>   availableForOrder,
                                      @Schema(type = "boolean", description = "availableForSale")
                                      JsonNullable<Boolean>   availableForSale,
                                      @Schema(type = "boolean", description = "availableForPurchase")
                                      JsonNullable<Boolean>   availableForPurchase,
                                      @Schema(type = "boolean", description = "availableForReturn")
                                      JsonNullable<Boolean>   availableForReturn) {

}
