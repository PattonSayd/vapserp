package vasp.backend.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Customer;
import vasp.backend.enums.ProjectStatus;

import java.time.Instant;

@Getter
@Setter
@Entity
@Table(name = "projects",
        indexes = {
                @Index(name = "idx_project_name", columnList = "name")
        })
public class Project extends BaseEntity{
    @Column(nullable = false,unique = true)
    private String name;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "customer_id")
    private Customer customer;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "responsibility_center_id")
    private ResponsibilityCenter responsibilityCenter;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "area_id")
    private Area area;

    @Enumerated(EnumType.ORDINAL)
    private ProjectStatus status;

    @Column(name = "description",length = 250)
    private String description;

    @Column(name = "estimated_duration")
    private long estimatedDuration;

    @Column(name = "estimated_start_date")
    private Instant estimatedStartDate;

    @Column(name = "estimated_complete_date")
    private Instant estimatedCompleteDate;

    @Column(name = "start_date")
    private Instant startDate;

    @Column(name = "complete_date")
    private Instant completeDate;

    @Column(name = "reason_for_start_delay")
    private String reasonForStartDelay;

    @Column(name = "reason_for_complete_delay")
    private String reasonForCompleteDelay;



}

