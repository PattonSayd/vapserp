package vasp.backend.entities.stock.color;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "colors")
public class Color extends BaseEntity {

    @Column(length = 50)
    private String name;

    @Column(length = 8)
    private String hexCode;
}

