package vasp.backend.entities.security;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;

import java.util.UUID;

@Entity
@Table(name = "roles")
@Getter
@Setter
public class Role  {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @Column(unique=true, nullable=false, length=50)
    private String name;

//    @OneToMany(fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
//    @JoinTable(name="privileges",
//            joinColumns = @JoinColumn(name = "role_id",referencedColumnName = "id")
//            )
//    private List<Privilege> privileges ;
//
//    @OneToMany(mappedBy = "roleRef", fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
//    private Set<FieldPermission> fieldPermissions = new HashSet<>();
}
