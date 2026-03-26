package vasp.backend.entities.security;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.User;
import vasp.backend.entities.module.Module;
import vasp.backend.enums.FilterCondition;

@Table(name = "user_predicates")
@Entity
@Getter
@Setter
public class UserPredicates extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "module_document_id")
    private Module module;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private User user;

    private String field;

    @Enumerated(EnumType.STRING)
    private FilterCondition filterCondition;

    private String value;
}
