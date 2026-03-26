package vasp.backend.entities.importFiles;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "import_accounting_groups")
public class ImportAccountGroup extends BaseEntity {

    @Column(name = "iag_name", nullable = false,length = 100)
    private String name;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_freight_expense",nullable = false)
    private AccountingAccount freightExpense ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_insurance_expense",nullable = false)
    private AccountingAccount insuranceExpense ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_custom_expense",nullable = false)
    private AccountingAccount customExpense;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_bank_expense",nullable = false)
    private AccountingAccount bankExpense ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_other_expense1",nullable = false)
    private AccountingAccount otherExpense1 ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_other_expense2",nullable = false)
    private AccountingAccount otherExpense2 ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_other_expense3",nullable = false)
    private AccountingAccount otherExpense3 ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_other_expense4",nullable = false)
    private AccountingAccount otherExpense4 ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iag_other_expense5",nullable = false)
    private AccountingAccount otherExpense15;


}
