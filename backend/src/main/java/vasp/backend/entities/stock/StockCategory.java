package vasp.backend.entities.stock;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Entity
@Table(name = "stock_categories",
        indexes = @Index(name = "idx_category_name", columnList = "name"))
@Getter
@Setter
public class StockCategory extends BaseEntity {
    @Column(nullable = false, length = 200,unique = true)
    private String name;
}
