package vasp.backend.entities.stock;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.enums.UnitTypeEnum;

@Entity
@Table(name = "units",
        indexes = {
                @Index(name = "idx_units_code", columnList = "code")
        })
@Getter
@Setter
public class Unit extends BaseEntity {

    @Column(nullable = false,length = 50,unique = true)
    private String code;
    /**
     * The capacity of the unit, e.g., liter, kilogram, cubic meter.
     * Using BigDecimal for precise decimal values.
     */
    @Enumerated(EnumType.ORDINAL)
    @Column(nullable = false,columnDefinition = "int default 1")
    private UnitTypeEnum unitType;


}
