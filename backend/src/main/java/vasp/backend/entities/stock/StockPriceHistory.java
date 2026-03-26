package vasp.backend.entities.stock;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

import java.math.BigDecimal;
import java.time.Instant;

@Entity
@Table(name = "stock_price_history")
@Getter
@Setter
public class StockPriceHistory extends BaseEntity {
    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "stock_price_id")
    private StockPrice stockPrice;

    private BigDecimal oldPrice;

    private BigDecimal newPrice;

    private Instant changedDate;
}
