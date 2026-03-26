package vasp.backend.dto.stock.stockPrice;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.StockPrice;

import java.math.BigDecimal;
import java.util.UUID;

public record StockPriceDto(
        UUID id,
        NamedRef stock,
        NamedRef priceType,
        NamedRef unit,
        NamedRef currency,
        BigDecimal price,
        AuditableDtoImpl auditable) {

    public static StockPriceDto fromEntity(StockPrice stc) {
        return new StockPriceDto(
                stc.getId(),
                stc.getStock() != null ? new NamedRef(stc.getStock().getId(), stc.getStock().getName()) : null,
                stc.getPriceType() != null ? new NamedRef(stc.getPriceType().getId(), stc.getPriceType().getName()) : null,
                stc.getUnit() != null ? new NamedRef(stc.getUnit().getId(), stc.getUnit().getCode()) : null,
                stc.getCurrency() != null ? new NamedRef(stc.getCurrency().getId(), stc.getCurrency().getName()) : null,
                stc.getPrice(),
                AuditableMapper.fromEntity(stc)
        );
    }

    public static StockPrice toEntity(StockPriceDto stockPriceDto) {
        StockPrice stockPrice = new StockPrice();
        stockPrice.setId(stockPriceDto.id);
        stockPrice.setPrice(stockPriceDto.price);
        return stockPrice;
    }
}
