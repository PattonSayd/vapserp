package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "import_accounting_group")
public class ImportAccountingGroup extends BaseEntity {
    @Column(name = "iag_name", length = 100, nullable = false)
    private String name;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_freight_expense", nullable = false)
    private AccountingAccount freightExpense;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_insurance_expense", nullable = false)
    private AccountingAccount insuranceExpense;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_customs_expense", nullable = false)
    private AccountingAccount customsExpense;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_bank_expense", nullable = false)
    private AccountingAccount bankExpense;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_other_expense_1", nullable = false)
    private AccountingAccount otherExpense1;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_other_expense_2", nullable = false)
    private AccountingAccount otherExpense2;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_other_expense_3", nullable = false)
    private AccountingAccount otherExpense3;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_other_expense_4", nullable = false)
    private AccountingAccount otherExpense4;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "iag_other_expense_5", nullable = false)
    private AccountingAccount otherExpense5;
}