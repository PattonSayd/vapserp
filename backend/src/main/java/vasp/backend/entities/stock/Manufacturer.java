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
@Table(name = "stock_manufacturers",indexes = {
        @Index(name = "name", columnList = "name"),

})
public class Manufacturer extends BaseEntity{

    @Column(length = 100, nullable = false)
    private String name;

}


