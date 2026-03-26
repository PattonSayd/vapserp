package vasp.backend.entities.stock;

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
@Table(name = "stocks_main_groups",indexes = {
        @Index(name = "idx_main_group_name",columnList = "name")
})

public class StockMainGroup extends BaseEntity {

    @Column(length = 100, nullable = false,unique = true)
    private String name;
}
