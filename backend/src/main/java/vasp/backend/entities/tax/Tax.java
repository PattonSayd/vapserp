package vasp.backend.entities.tax;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.enums.TaxTypeEnum;

import java.math.BigDecimal;

@Entity
@Table(name = "taxes")
@Getter
@Setter
public class Tax extends BaseEntity {

    @Column(unique = true, nullable = false)
    private String name;
    @Column(name = "tax_value")
    private BigDecimal taxValue;

    @Enumerated(EnumType.ORDINAL)
    private TaxTypeEnum taxType;
}
