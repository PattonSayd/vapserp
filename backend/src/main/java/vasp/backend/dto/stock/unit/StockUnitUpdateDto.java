package vasp.backend.dto.stock.unit;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.math.BigDecimal;
import java.util.UUID;

public record StockUnitUpdateDto(
        @Schema(type = "UUID", description = "id")
        JsonNullable<UUID> id,
        @Schema(type = "UUID", description = "unitId")
        JsonNullable<UUID> unitId,
        @Schema(type = "number", description = "capacity")
        JsonNullable<BigDecimal> capacity,
        @Schema(type = "boolean", description = "capacity")
        JsonNullable<Boolean> mainUnit,
        @Schema(type = "number", description = "grossWeight")
        JsonNullable<BigDecimal> grossWeight,
        @Schema(type = "number", description = "netWeight")
        JsonNullable<BigDecimal> netWeight,
        @Schema(type = "number", description = "coefficient")
        JsonNullable<BigDecimal> coefficient
) { }
