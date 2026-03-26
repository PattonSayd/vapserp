package vasp.backend.entities.customer;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;

import java.util.UUID;

@Entity
@Getter
@Setter
@Table(name = "additional_detail_keys", uniqueConstraints = @UniqueConstraint(
        name = "uk_additional_detail_key_name",
        columnNames = {"key_name"}
))
public class AdditionalDetailKey {
    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @Column(name = "key_name", length = 50, nullable = false)
    private String keyName;
}
