package vasp.backend.dto.stock.stockPrice;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.math.BigDecimal;
import java.util.UUID;

public record StockPriceUpdateDto(@Schema(type = "UUID", description = "priceTypeId")
                                  JsonNullable<UUID> priceTypeId,
                                  @Schema(type = "UUID", description = "priceTypeId")
                                  JsonNullable<UUID> unitId,
                                  @Schema(type = "UUID", description = "priceTypeId")
                                  JsonNullable<UUID> currencyId,
                                  @Schema(type = "number", description = "priceTypeId")
                                  JsonNullable<BigDecimal> price) {

}
