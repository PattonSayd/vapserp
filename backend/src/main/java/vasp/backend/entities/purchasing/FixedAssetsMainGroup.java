package vasp.backend.entities.purchasing;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "fixed_assets_main_groups")
public class FixedAssetsMainGroup extends BaseEntity {
    @Column(name = "fmg_name", length = 50, nullable = false)
    private String name;
}