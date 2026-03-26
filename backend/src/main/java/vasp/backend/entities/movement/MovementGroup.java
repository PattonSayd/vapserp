package vasp.backend.entities.movement;

import jakarta.persistence.*;
import lombok.*;
import vasp.backend.entities.BaseEntity;

@Entity
@Table(name = "movement_groups")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class MovementGroup extends BaseEntity {

    @Column(name = "mvg_name", nullable = false)
    private String name;
}
