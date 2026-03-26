package vasp.backend.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
@Entity
@Table(name = "currency_rate_history",
        indexes = {
                @Index(name = "idx_currency_rate_currency_id", columnList = "currency_id"),
                @Index(name = "idx_currency_rate_date", columnList = "date")
        })
public class CurrencyRateHistory extends BaseEntity {
    @ManyToOne(optional = false)
    @JoinColumn(name = "currency_id", nullable = false)
    private Currency currency;

    @Column(nullable = false, precision = 19, scale = 6)
    private BigDecimal rate;

    @Column(name = "date", nullable = false)
    private LocalDateTime date;
}
