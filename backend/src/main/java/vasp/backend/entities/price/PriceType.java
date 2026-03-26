package vasp.backend.entities.price;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.enums.PriceCalculationType;

import java.time.Instant;

@Getter
@Setter
@Entity
@Table(name = "price_types")
public class PriceType extends BaseEntity {

    @Column(nullable = false, length = 100)
    private String name;

    private Instant expirationDate;

    private boolean includeTax;

    @Enumerated(EnumType.ORDINAL)
    private PriceCalculationType calculationType;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    @JoinColumn(name = "price_type_expression_id")
    private PriceTypeExpression expression;


}
