package vasp.backend.entities.importFiles;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Customer;
import vasp.backend.enums.purchasing.ExpenseDistributionEnum;

@Getter
@Setter
@Entity
@Table(name = "imf_import_files")
public class ImportFile extends BaseEntity {

    @Column(name = "imf_line_code", nullable = false,length = 50)
    private String code;

    @Column(name = "imf_line_name", nullable = false,length = 100)
    private String name;

    @Column(name = "imf_line_description", length = 100)
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "imf_customer", nullable = false)
    private Customer customer ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "imf_area")
    private Area area ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "imf_custom")
    private Customs custom ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "imf_accounting_group")
    private ImportAccountGroup  accountGroup;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "imf_expense_distribution_criteria", nullable = false)
    private ExpenseDistributionEnum expenseDistribution;



}
