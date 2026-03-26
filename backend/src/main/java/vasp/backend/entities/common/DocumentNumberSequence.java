package vasp.backend.entities.common;

import jakarta.persistence.*;
import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "document_number_sequences",
        uniqueConstraints = @UniqueConstraint(columnNames = {"serial", "document_type"}))
@Data
@Getter
@Setter
public class DocumentNumberSequence {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(name = "serial", length = 4, nullable = false)
    private String serial;
    @Column(name = "document_type", length = 50, nullable = false)
    private String documentType;
    @Column(name = "last_number", nullable = false)
    private Long lastNumber;
}
