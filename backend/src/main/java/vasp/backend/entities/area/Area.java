package vasp.backend.entities.area;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.enums.AreaType;

import java.util.UUID;

@Entity
@Table(name = "areas")
@Getter
@Setter
public class Area extends BaseEntity {

    @Column()
    private UUID parentId;

    @Column(nullable = false, length = 50)
    private String code;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(name = "type", nullable = false)
    @Enumerated(EnumType.ORDINAL)
    private AreaType areaType;

    @Column(length = 150)
    private String description;

}
