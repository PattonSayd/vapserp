package vasp.backend.entities.stock.color;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

import java.util.ArrayList;
import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "color_groups")
public class ColorGroup extends BaseEntity {
    @Column(length = 50)
    private String name;

    @OneToMany(mappedBy = "colorGroup", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ColorGroupDetail> details = new ArrayList<>();
}
