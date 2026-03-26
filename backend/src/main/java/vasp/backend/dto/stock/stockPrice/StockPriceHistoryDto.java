package vasp.backend.dto.stock.stockPrice;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.StockPriceHistory;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.UUID;

public record StockPriceHistoryDto(UUID id, UUID stockPriceId, BigDecimal oldPrice, BigDecimal newPrice,
                                   Instant changedDate,
                                   AuditableDtoImpl auditable) {

    public static StockPriceHistoryDto fromEntity(StockPriceHistory entity) {
        return new StockPriceHistoryDto(
                entity.getId(),
                entity.getStockPrice() != null ? entity.getStockPrice().getId() : null,
                entity.getOldPrice(),
                entity.getNewPrice(),
                entity.getChangedDate(),
                AuditableMapper.fromEntity(entity)
        );
    }

    public static StockPriceHistory toEntity(StockPriceHistoryDto dto) {
        StockPriceHistory entity = new StockPriceHistory();
        entity.setId(dto.id);
        entity.setOldPrice(dto.oldPrice);
        entity.setNewPrice(dto.newPrice);
        entity.setChangedDate(dto.changedDate);
        return entity;
    }
}
