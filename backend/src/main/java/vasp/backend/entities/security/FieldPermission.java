package vasp.backend.entities.security;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;

import java.util.UUID;

@Entity
@Getter
@Setter
public class FieldPermission {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @Column(name = "doc_name")
    private String docName;

    @Column(name = "field_name", nullable = false)
    private String fieldName;

    @Column(name = "view", columnDefinition = "BOOLEAN DEFAULT true")
    private boolean view;

    @Column(name = "edit",columnDefinition = "BOOLEAN DEFAULT true")
    private boolean edit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "role_id")
    private Role roleRef;

}
