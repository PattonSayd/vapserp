package vasp.backend.dto.currency;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.math.BigDecimal;

public record CurrencyUpdateDto(
                                @Schema(type = "String", description = "code")
                                JsonNullable<String> code,
                                @Schema(type = "String", description = "name")
                                JsonNullable<String> name,
                                @Schema(type = "String", description = "symbol")
                                JsonNullable<String> symbol,
                                @Schema(type = "BigDecimal", description = "exchangeRateToBase")
                                JsonNullable<BigDecimal> exchangeRateToBase
                               ) {

}
