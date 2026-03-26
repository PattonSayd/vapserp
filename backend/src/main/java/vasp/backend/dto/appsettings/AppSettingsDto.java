package vasp.backend.dto.appsettings;

import vasp.backend.dto.currency.CurrencyViewDto;
import vasp.backend.entities.AppSettings;
import vasp.backend.enums.CostingMethodEnum;

import java.math.BigDecimal;
import java.util.UUID;

public record AppSettingsDto(
        UUID id,
        CurrencyViewDto defaultCurrency,
        Integer decimalPlaces,
        BigDecimal tax,
        String industry,
        CostingMethodEnum costingMethod,
        String dateFormat,
        String country,
        String city,
        String region,
        String address,
        String brandColor

) {
    public static AppSettingsDto fromEntity(AppSettings entity) {
        return new AppSettingsDto(
                entity.getId(),
                entity.getDefaultCurrency() != null ?
                        new CurrencyViewDto(
                                entity.getDefaultCurrency().getId(),
                                entity.getDefaultCurrency().getCode(),
                                entity.getDefaultCurrency().getName(),
                                entity.getDefaultCurrency().getSymbol() != null
                                        ? entity.getDefaultCurrency().getSymbol()
                                        : ""
                        )
                        :
                        null,
                entity.getDecimalPlaces(),
                entity.getTax(),
                entity.getIndustry(),
                entity.getCostingMethod(),
                entity.getDateFormat(),
                entity.getCountry(),
                entity.getCity(),
                entity.getRegion(),
                entity.getAddress(),
                entity.getBrandColor()
        );
    }
}
