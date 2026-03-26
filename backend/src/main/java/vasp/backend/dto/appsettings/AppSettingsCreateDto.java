package vasp.backend.dto.appsettings;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import vasp.backend.enums.CostingMethodEnum;

import java.math.BigDecimal;
import java.util.UUID;

public record AppSettingsCreateDto(
        UUID defaultCurrencyId,

        @NotNull
        @Min(value = 0)
        @Max(value = 6)
        Integer decimalPlaces,

        @NotNull
        BigDecimal tax,

        @NotNull
        @Size(max = 255)
        String industry,

        @NotNull
        CostingMethodEnum costingMethod,

        @NotNull
        @Size(max = 15)
        String dateFormat,

        @Size(max = 50)
        String country,
        @Size(max = 50)
        String city,
        @Size(max = 50)
        String region,
        @Size(max = 255)
        String address,
        @Size(max = 255)
        String brandColor
) {
}
