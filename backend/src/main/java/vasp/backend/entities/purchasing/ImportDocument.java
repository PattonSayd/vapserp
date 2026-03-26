package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.importFiles.Customs;
import vasp.backend.enums.purchasing.ExpenseDistributionCriteria;

@Getter
@Setter
@Entity
@Table(name = "import_documents")
public class ImportDocument extends BaseEntity {
    @Column(name = "imd_code", length = 50, nullable = false, unique = true)
    private String code;

    @Column(name = "imd_name", length = 100, nullable = false)
    private String name;

    @Column(name = "imd_description", length = 100)
    private String description;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "imd_customer", nullable = false)
    private Customer customer;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    @JoinColumn(name = "imd_departure_country")
    private Area departureCountry;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private Customs customs;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private ImportAccountingGroup accountingGroup;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "imd_expense_distribution_criteria", nullable = false)
    private ExpenseDistributionCriteria expenseDistributionCriteria = ExpenseDistributionCriteria.MARKET_VALUE;

}
