package vasp.backend.entities.stock;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "stock_units",
        uniqueConstraints = @UniqueConstraint(
                name = "uk_stock_unit", columnNames = {"stock_id", "unit_id"}
        ),
        indexes = @Index(name = "idx_stock_units_stock", columnList = "stock_id"))
@Getter
@Setter
public class StockUnit extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stock_id")
    private Stock stock;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "unit_id",nullable = false)
    private Unit unit;
    /**
     * The capacity of the unit, e.g., liter, kilogram, cubic meter.
     * Using BigDecimal for precise decimal values.
     */
    @Column(name = "capacity", precision = 19, scale = 4,columnDefinition = "decimal(19,4) default 0")
    private BigDecimal capacity;

    @Column(name = "gross_weight", precision = 19, scale = 4,columnDefinition = "decimal(19,4) default 0")
    private BigDecimal grossWeight;

    @Column(name = "net_weight", precision = 19, scale = 4,columnDefinition = "decimal(19,4) default 0")
    private BigDecimal netWeight;

    @Column(name = "coefficient", precision = 19, scale = 4,columnDefinition = "decimal(19,4) default 1")
    private BigDecimal coefficient;

    @Column(name = "main_unit", columnDefinition = "boolean default false")
    private Boolean mainUnit;

}
