package vasp.backend.entities.security;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;
import vasp.backend.entities.module.Module;

import java.util.UUID;

@Entity
@Table(name = "privileges")
@Getter
@Setter
public class Privilege {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "module_document_id")
    private Module module;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "role_id")
    private Role role;

    @Enumerated(EnumType.STRING)
    @Column(name = "view_record_scope", nullable = false)
    private RecordScope viewRecordScope = RecordScope.NONE;

    @Enumerated(EnumType.STRING)
    @Column(name = "view_time_scope", nullable = false)
    private TimeScope viewTimeScope = TimeScope.ANY;

    @Enumerated(EnumType.STRING)
    @Column(name = "create_record_scope", nullable = false)
    private RecordScope createRecordScope = RecordScope.NONE;

    @Enumerated(EnumType.STRING)
    @Column(name = "create_time_scope", nullable = false)
    private TimeScope createTimeScope = TimeScope.ANY;

    @Enumerated(EnumType.STRING)
    @Column(name = "update_record_scope", nullable = false)
    private RecordScope updateRecordScope = RecordScope.NONE;

    @Enumerated(EnumType.STRING)
    @Column(name = "update_time_scope", nullable = false)
    private TimeScope updateTimeScope = TimeScope.ANY;

    @Enumerated(EnumType.STRING)
    @Column(name = "delete_record_scope", nullable = false)
    private RecordScope deleteRecordScope = RecordScope.NONE;

    @Enumerated(EnumType.STRING)
    @Column(name = "delete_time_scope", nullable = false)
    private TimeScope deleteTimeScope = TimeScope.ANY;
}
