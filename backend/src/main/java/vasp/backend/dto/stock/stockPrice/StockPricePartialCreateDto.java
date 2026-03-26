package vasp.backend.dto.stock.stockPrice;

import jakarta.validation.constraints.NotNull;
import vasp.backend.entities.Currency;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.stock.*;

import java.math.BigDecimal;
import java.util.UUID;

public record StockPricePartialCreateDto(@NotNull UUID priceTypeId,
                                         @NotNull UUID unitId,
                                         @NotNull UUID currencyId,
                                         BigDecimal price) {

    public static StockPrice toEntity(StockPricePartialCreateDto dto, PriceType priceType, Unit unit, Currency currency, Stock stock) {
        StockPrice sp = new StockPrice();
        sp.setStock(stock);
        sp.setPriceType(priceType);
        sp.setUnit(unit);
        sp.setCurrency(currency);
        sp.setPrice(dto.price());
        return sp;
    }
}
