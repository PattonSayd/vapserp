package vasp.backend.dto.appsettings;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Size;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.enums.CostingMethodEnum;

import java.math.BigDecimal;
import java.util.UUID;

public record AppSettingsUpdateDto(
        @Schema(type = "UUID", description = "Currency ID")
        JsonNullable<UUID> defaultCurrencyId,

        @Min(value = 0)
        @Max(value = 6)
        @Schema(type = "Integer", description = "Decimal Places")
        JsonNullable<Integer> decimalPlaces,

        @Schema(type = "Number", description = "Tax")
        JsonNullable<BigDecimal> tax,

        @Schema(type = "Integer", description = "Costing Method", allowableValues = {"0 FIFO", "1 LIFO", "2 AVERAGE"})
        JsonNullable<CostingMethodEnum> costingMethod,

        @Schema(type = "String", description = "Date Format", example = "MM/DD/YYYY")
        @Size(max = 15)
        JsonNullable<String> dateFormat,

        @Schema(type = "String", description = "Industry", example = "Retail")
        @Size(max = 255)
        JsonNullable<String> industry,

        @Schema(type = "String", description = "Country", example = "Azerbaijan")
        @Size(max = 50)
        JsonNullable<String> country,
        @Schema(type = "String", description = "City", example = "Baku")
        @Size(max = 50)
        JsonNullable<String> city,
        @Schema(type = "String", description = "Region", example = "Absheron")
        @Size(max = 50)
        JsonNullable<String> region,
        @Schema(type = "String", description = "Address", example = "8november avenue, 100")
        @Size(max = 255)
        JsonNullable<String> address,
        @Schema(type = "String", description = "Brand color", example = "#FF5733")
        @Size(max = 255)
        JsonNullable<String> brandColor
) {
}
