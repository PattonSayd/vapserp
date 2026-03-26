package vasp.backend.dto.stock.batch;

import io.swagger.v3.oas.annotations.media.Schema;
import org.hibernate.validator.constraints.Length;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record BatchUpdateDto(
                             @Schema(type = "String", description = "code")
                             @Length(max = 100)
                             JsonNullable<String> code,
                             @Schema(type = "String", description = "productId")
                             @NotEmptyOrNull
                             JsonNullable<UUID> productId,
                             @Schema(type = "String", description = "manufacturerDate",pattern = "yyyy-MM-dd")
                             JsonNullable<LocalDate> manufacturerDate,
                             @Schema(type = "String", description = "expireDate",pattern = "yyyy-MM-dd")
                             JsonNullable<LocalDate> expireDate,
                             @Schema(type = "String", description = "description")
                             JsonNullable<String> description,
                             @Schema(type = "number", description = "grossWeight")
                             @OnlyPositiveNumber
                             JsonNullable<BigDecimal> grossWeight,
                             @Schema(type = "number", description = "netWeight")
                             @OnlyPositiveNumber
                             JsonNullable<BigDecimal> netWeight,
                             @Schema(type = "number", description = "width")
                             @OnlyPositiveNumber
                             JsonNullable<BigDecimal> width,
                             @Schema(type = "number", description = "length")
                             @OnlyPositiveNumber
                             JsonNullable<BigDecimal> length,
                             @Schema(type = "number", description = "height")
                             @OnlyPositiveNumber
                             JsonNullable<BigDecimal> height,
                             @Schema(type = "number", description = "gravity")
                             @OnlyPositiveNumber
                             JsonNullable<BigDecimal> gravity,
                             @Schema(type = "String", description = "customCode1",maxLength = 100)
                             JsonNullable<String> customCode1,
                             @Schema(type = "String", description = "customCode2",maxLength = 100)
                             JsonNullable<String> customCode2,
                             @Schema(type = "String", description = "customCode3",maxLength = 100)
                             JsonNullable<String> customCode3,
                             @Schema(type = "String", description = "customCode4",maxLength = 100)
                             JsonNullable<String> customCode4,
                             @Schema(type = "String", description = "customCode5",maxLength = 100)
                             JsonNullable<String> customCode5,
                             @Schema(type = "String", description = "customCode6",maxLength = 100)
                             JsonNullable<String> customCode6,
                             @Schema(type = "String", description = "customCode7",maxLength = 100)
                             JsonNullable<String> customCode7,
                             @Schema(type = "String", description = "customCode8",maxLength = 100)
                             JsonNullable<String> customCode8,
                             @Schema(type = "String", description = "customCode9",maxLength = 100)
                             JsonNullable<String> customCode9,
                             @Schema(type = "String", description = "customCode10",maxLength = 100)
                             JsonNullable<String> customCode10
)
{
}
