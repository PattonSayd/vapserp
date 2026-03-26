package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.stock.Unit;

@Getter
@Setter
@Entity
@Table(name = "fixed_assets")
public class FixedAsset extends BaseEntity {
    @Column(name = "fxa_code", length = 50, nullable = false, unique = true)
    private String code;

    @Column(name = "fxa_name", length = 100, nullable = false)
    private String name;

    @Column(name = "fxa_description", length = 100)
    private String description;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    @JoinColumn(name = "fxa_unit_id", nullable = false)
    private Unit unit;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private AssignedDepartment assignedDepartment;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    @JoinColumn(name = "fxa_assigned_employee_id")
    private Employee assignedEmployee;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private FixedAssetsMainGroup mainGroup;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private FixedAssetsSubGroup subGroup;

    @Column(name = "fxa_depreciation_rate", nullable = false)
    private Double depreciationRate;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private FixedAssetsAccountingGroup accountingGroup;
}
