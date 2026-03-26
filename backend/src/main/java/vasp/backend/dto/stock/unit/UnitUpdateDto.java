package vasp.backend.dto.stock.unit;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.enums.UnitTypeEnum;

public record UnitUpdateDto(
        @Schema(type = "string", description = "name")
        JsonNullable<String> code,
        @Schema(type = "string", description = "type")
        JsonNullable<UnitTypeEnum> unitType) {
}
