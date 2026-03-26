package vasp.backend.entities;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.tax.Tax;

@Getter
@Setter
@Entity
@Table(name = "expenses",
        indexes = {
                @Index(name = "idx_expense_name", columnList = "exp_name")
        })
public class Expense extends BaseEntity {

    @Column(name = "exp_code", nullable = false, unique = true, length = 50)
    private String code;

    @Column(name = "exp_name", nullable = false, unique = true, length = 100)
    private String name;

    @Column(name = "exp_foreign_name", length = 100)
    private String foreignName;

    @Column(name = "exp_tax_code", length = 100)
    private String taxCode;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "exp_main_group_id")
    private ExpenseMainGroup expenseMainGroup;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "exp_sub_group_id")
    private ExpenseSubGroup expenseSubGroup;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "exp_unit_id")
    private Unit unit;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "exp_tax_id")
    private Tax tax;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "exp_accounting_account_id")
    private AccountingAccount accountingAccount;


}
