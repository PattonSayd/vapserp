package vasp.backend.entities.module;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;
import java.util.UUID;


@Getter
@Setter
@Entity
@Table(name = "modules")
public class Module  {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "parent_id", nullable = false)
    private Module parent;

    @Column(nullable = false)
    private Integer orderNumber;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(nullable = false, length = 100)
    private String displayName;

    @Column(nullable = false, length = 200)
    private String url;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String icon;

    @Column(nullable = false, length = 100)
    private String type;
}
