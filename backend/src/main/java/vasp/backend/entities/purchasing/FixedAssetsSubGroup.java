package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "fixed_assets_sub_group")
public class FixedAssetsSubGroup extends BaseEntity {
    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "fsg_main_group_id", nullable = false)
    private FixedAssetsMainGroup mainGroup;

    @Column(name = "fsg_name", length = 50, nullable = false)
    private String name;
}