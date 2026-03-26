package vasp.backend.dto.stock.stockPrice;

import vasp.backend.entities.stock.StockPrice;

import java.math.BigDecimal;
import java.util.UUID;

public record StockPriceCreateDto(
        UUID stockId,
        UUID priceTypeId,
        UUID unitId,
        UUID currencyId,
        BigDecimal price

) {

    public static StockPrice toEntity(StockPriceCreateDto dto) {
        StockPrice s = new StockPrice();
        s.setPrice(dto.price);
        return s;
    }
}
