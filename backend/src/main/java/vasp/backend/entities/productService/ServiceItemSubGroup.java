package vasp.backend.entities.productService;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.stock.StockMainGroup;


@Getter
@Setter
@Entity
@Table(name = "service_sub_groups")
public class ServiceItemSubGroup extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "main_group_id", nullable = false)
    private ServiceItemMainGroup mainGroup;

    @Column(length = 100, nullable = false)
    private String name;

}