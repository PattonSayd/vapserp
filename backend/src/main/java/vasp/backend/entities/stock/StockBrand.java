package vasp.backend.entities.stock;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Entity
@Table(name = "stock_brands",
        indexes = {
                @Index(name = "idx_stock_brand_name", columnList = "name")
        })
@Getter
@Setter
public class StockBrand  extends BaseEntity {
    @Column(nullable = false,length = 50,unique = true)
    private String name;
}
