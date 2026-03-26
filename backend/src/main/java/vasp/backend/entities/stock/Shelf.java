package vasp.backend.entities.stock;


import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Entity
@Table(name = "shelves",
        indexes = {
                @Index(name = "idx_stock_shelf_name", columnList = "name")
        })
@Getter
@Setter
public class Shelf extends BaseEntity {

        @Column(nullable = false, length = 200,unique = true)
        private String name;

        @Column( length = 300)
        private String description;
}
