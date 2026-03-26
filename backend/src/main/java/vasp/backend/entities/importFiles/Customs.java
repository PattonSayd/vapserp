package vasp.backend.entities.importFiles;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "customs")
public class Customs extends BaseEntity {
    @Column(name = "ctm_name", length = 100, nullable = false)
    private String name;
}