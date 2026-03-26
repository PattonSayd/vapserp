package vasp.backend.entities.security;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;

import java.util.UUID;

@Entity
@Table(name = "super_admins")
@Getter
@Setter
public class SuperAdmin {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @Column(nullable = false, unique = true, length = 50)
    private String username; // root

    @Column(nullable = false, length = 255)
    private String password; // encrypted password

    @Column(nullable = false, length = 100)
    private String email;

    @Column(nullable = false)
    private boolean active = true;

    @Column(length = 100)
    private String fullName;
}