package vasp.backend.entities.employee;

import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "employees")
public class Employee extends BaseEntity {
    private String name;
}
