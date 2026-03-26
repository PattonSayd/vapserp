package vasp.backend.entities.customer;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.employee.Employee;

@Entity
@Table(name = "store_branches",
        indexes = {
                @Index(name = "idx_store_branch_code", columnList = "code"),
                @Index(name = "idx_store_branch_name", columnList = "name")
        })
@Getter
@Setter
public class StoreBranch extends BaseEntity {

    @Column(nullable = false, length = 20, unique = true)
    private String code;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(length = 20)
    private String tin;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "representative_id")
    private Employee representative;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "region_id")
    private Area region;

    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "customer_id")
    private Customer customer;
}
