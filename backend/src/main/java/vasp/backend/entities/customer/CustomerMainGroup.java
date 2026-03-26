package vasp.backend.entities.customer;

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
@Table(name = "customers_main_groups", indexes = {
        @Index(name = "idx_customer_main_group_name", columnList = "name")
})
public class CustomerMainGroup extends BaseEntity {
    @Column(length = 100, nullable = false)
    private String name;
}
