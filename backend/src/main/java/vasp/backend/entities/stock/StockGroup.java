package vasp.backend.entities.stock;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

import java.util.UUID;


@Getter
@Setter
@Entity
@Table(name = "stock_groups")
public class StockGroup extends BaseEntity {

    @Column(nullable = true,name = "ref_id")
    private UUID refId;

    @Column(length = 50)
    private String name;
}
