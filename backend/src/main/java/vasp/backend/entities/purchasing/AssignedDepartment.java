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
@Table(name = "assigned_departments")
public class AssignedDepartment extends BaseEntity {
    @Column(name = "asd_code", length = 50, nullable = false, unique = true)
    private String code;

    @Column(name = "asd_name", length = 100, nullable = false)
    private String name;
}