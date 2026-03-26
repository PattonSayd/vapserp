package vasp.backend.dto.tax;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.enums.TaxTypeEnum;

import java.math.BigDecimal;

public record TaxUpdateDto(
        @Schema(type = "String", description = "Tax name")
        @NotEmptyOrNull
        JsonNullable<String> name,
        @Schema(type = "Number", description = "Tax value")
        JsonNullable<BigDecimal> taxValue,
        @Schema(type = "Integer", description = "Tax type", allowableValues = {"0 VAT", "1 EXCISE", "2 WITHHOLDING_TAX (OMV)"})
        JsonNullable<TaxTypeEnum> taxType
) {
}
