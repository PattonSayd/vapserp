package vasp.backend.entities.purchasing;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "closing_reasons", indexes = {
        @Index(name = "idx_cls_name", columnList = "cls_name")
})
public class ClosingReason extends BaseEntity {

    @Column(name = "cls_name", nullable = false, length = 100)
    private String name;

    @Column(name = "cls_description", length = 200)
    private String description;
}

