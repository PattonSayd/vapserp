package vasp.backend.entities.stock.size;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;


@Getter
@Setter
@Entity
@Table(name = "size_group_details",
        uniqueConstraints = @UniqueConstraint(
                name = "uk_size_group_color",
                columnNames = {"size_group_id","size_id"}
        ))
public class SizeGroupDetail extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "size_group_id")
    private SizeGroup sizeGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "size_id")
    private Size size;

}
