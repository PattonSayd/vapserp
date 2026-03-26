package vasp.backend.dto.currency;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.Currency;

import java.math.BigDecimal;
import java.util.UUID;

public record CurrencyDto(UUID id,
                          @NotEmptyOrNull String code,
                          @NotEmptyOrNull String name,
                          String symbol,
                          BigDecimal exchangeRateToBase,
                          AuditableDtoImpl auditable) {
    public static CurrencyDto fromEntity(Currency currency) {
        return new CurrencyDto(
                currency.getId(),
                currency.getCode(),
                currency.getName(),
                currency.getSymbol(),
                currency.getExchangeRateToBase(),
                AuditableMapper.fromEntity(currency)
        );
    }

    public static Currency toEntity(CurrencyDto currencyDto) {
        Currency currency = new Currency();
        currency.setId(currencyDto.id());
        currency.setCode(currencyDto.code());
        currency.setName(currencyDto.name());
        currency.setSymbol(currencyDto.symbol());
        currency.setExchangeRateToBase(currencyDto.exchangeRateToBase());
        return currency;
    }
}
