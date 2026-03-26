package vasp.backend.entities.price;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;

import java.math.BigDecimal;

@Getter
@Setter
@Entity
@Table(name = "price_type_expressions",
        uniqueConstraints = {
                @UniqueConstraint(columnNames = {"price_type_id", "operator"})
        })
public class PriceTypeExpression extends BaseEntity {


    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "price_type_id")
    private PriceType ctPriceType;

    @Enumerated(EnumType.ORDINAL)
    private PriceTypeExpressionOperatorEnum operator;

    @Column(name = "\"value\"")
    private BigDecimal value;
}
