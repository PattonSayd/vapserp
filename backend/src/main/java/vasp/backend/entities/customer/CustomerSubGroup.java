package vasp.backend.entities.customer;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "customer_sub_groups", indexes = {
        @Index(name = "idx_customer_sub_group_name", columnList = "name"),
})

public class CustomerSubGroup extends BaseEntity {
    @Column(length = 100, nullable = false)
    private String name;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "main_group_id", nullable = false)
    private CustomerMainGroup mainGroup;
}
