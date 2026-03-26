package vasp.backend.dto.currency;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.CurrencyRateHistory;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record CurrencyRateHistoryDto(NamedRef currency,
                                     BigDecimal rate,
                                     LocalDateTime date) {
    public static CurrencyRateHistoryDto fromEntity(CurrencyRateHistory entity) {
        return new CurrencyRateHistoryDto(
                entity.getCurrency() != null ? new NamedRef(entity.getCurrency().getId(), entity.getCurrency().getName()) : null,
                entity.getRate(),
                entity.getDate()
        );
    }
}
