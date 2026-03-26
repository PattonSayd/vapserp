package vasp.backend.dto.stock.stockPrice;

import vasp.backend.entities.stock.StockPriceHistory;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.UUID;

public record StockPriceHistoryCreateDto(UUID stockPriceId, BigDecimal oldPrice, BigDecimal newPrice,
                                         Instant changedDate) {

    public static StockPriceHistory toEntity(StockPriceHistoryCreateDto dto) {
        StockPriceHistory entity = new StockPriceHistory();
        entity.setOldPrice(dto.oldPrice);
        entity.setNewPrice(dto.newPrice);
        entity.setChangedDate(dto.changedDate);
        return entity;
    }
}
