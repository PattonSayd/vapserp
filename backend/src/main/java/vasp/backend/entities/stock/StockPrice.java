package vasp.backend.entities.stock;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.DynamicUpdate;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.Currency;
import vasp.backend.entities.price.PriceType;

import java.math.BigDecimal;

@Entity
@Table(name = "stock_prices",
        uniqueConstraints = @UniqueConstraint(
                name = "uk_stock_price_type_unit_currency",
                columnNames = {"stock_id", "price_type_id", "unit_id", "currency_id"}
        ))
@Getter
@Setter
@DynamicUpdate
public class StockPrice extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stock_id")
    private Stock stock;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "price_type_id")
    private PriceType priceType;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "unit_id")
    private Unit unit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "currency_id")
    private Currency currency;

    private BigDecimal price;

}
