package vasp.backend.entities.stock.color;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "color_group_details",
        uniqueConstraints = @UniqueConstraint(
                name = "uk_color_group_color",
                columnNames = {"color_group_id","color_id"}
        ))
public class ColorGroupDetail extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "color_group_id")
    private ColorGroup colorGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "color_id", nullable = false)
    private Color color;

}
