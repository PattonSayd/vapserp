package vasp.backend.entities.purchasing;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "delivery_types", indexes = {
    @Index(name = "idx_dty_name", columnList = "dty_name")
})
public class DeliveryType extends BaseEntity {

    @Column(name = "dty_name", nullable = false, length = 100,unique = true)
    private String name;

    @Column(name = "dty_description", length = 200)
    private String description;
}

