package vasp.backend.entities;


import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

import java.time.Instant;

@Getter
@Setter
@Entity
@Table(name = "responsibility_centers",
        indexes = {
                @Index(name = "idx_responsibility_name", columnList = "name")
        })
public class ResponsibilityCenter extends BaseEntity{
    @Column(nullable = false)
    private String name;
}
