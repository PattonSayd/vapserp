package vasp.backend.entities.stock.size;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "size_groups")
public class SizeGroup extends BaseEntity {
    @Column(length = 50)
    private String name;
}
