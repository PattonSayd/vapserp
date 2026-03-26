package vasp.backend.entities.security;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;

import java.util.UUID;

@Entity
@Table(name = "role_privileges")
@Getter
@Setter
public class RolePrivilege  {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @Column(name = "role_id", nullable = false)
    private UUID roleId;

    @Column(name = "privilege_id")
    private UUID privilegeId;

}
