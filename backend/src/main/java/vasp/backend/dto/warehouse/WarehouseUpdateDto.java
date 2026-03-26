package vasp.backend.dto.warehouse;

import com.fasterxml.jackson.annotation.JsonFilter;
import io.swagger.v3.oas.annotations.media.Schema;
import org.hibernate.validator.constraints.Length;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.number.NotNullInteger;
import vasp.backend.enums.WarehouseEnum;
import vasp.backend.enums.WarehouseType;

import java.math.BigDecimal;
import java.util.UUID;

@JsonFilter("WAREHOUSE_DEFINITION_CARD")
public record WarehouseUpdateDto(
        @Schema(type = "string", description = "name")
        JsonNullable<String> name,
        @Schema(type = "number", description = "type")
        JsonNullable<WarehouseType> type,
        @Schema(type = "UUID", description = "responsibilityCenterId")
        JsonNullable<UUID> responsibilityCenterId,
        @Schema(type = "string", description = "phone number")
        JsonNullable<String> telNumber,
        @Schema(type = "string", description = "address",maxLength = 200)
        @Length(max = 200)
        JsonNullable<String> address,
        @Schema(type = "string", description = "longitude")
        JsonNullable<String> longitude,
        @Schema(type = "string", description = "longitude")
        JsonNullable<String> latitude,
        @Schema(type = "number", description = "total Area")
        JsonNullable<BigDecimal> totalArea,
        @Schema(type = "number", description = "total valu")
        JsonNullable<BigDecimal> totalVolume,
        @Schema(type = "number", description = "type")
        JsonNullable<WarehouseEnum> warehouseEnum)
{

}
