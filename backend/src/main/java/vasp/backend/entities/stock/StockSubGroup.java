package vasp.backend.entities.stock;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(
        name = "stock_sub_groups",
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "uk_stock_sub_group_name_and_main_group",
                        columnNames = {"name", "main_group_id"}
                )
        }
)
public class StockSubGroup extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "main_group_id", nullable = false)
    private StockMainGroup mainGroup;

    @Column(length = 100, nullable = false)
    private String name;

}
