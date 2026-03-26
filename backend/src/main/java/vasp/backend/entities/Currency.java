package vasp.backend.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
@Entity
@Table(name = "currencies",
        indexes = {
                @Index(name = "idx_currency_code", columnList = "code"),
                @Index(name = "idx_currency_name", columnList = "name")
        })
public class Currency extends BaseEntity {

    @Column(nullable = false, length = 3, unique = true)
    private String code;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(length = 10)
    private String symbol;

    @Column(nullable = false)
    private BigDecimal exchangeRateToBase;
}
