package vasp.backend.entities;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "accounting_accounts",
        indexes = {
                @Index(name = "idx_accounting_accounts_name", columnList = "acc_name")
        })
public class AccountingAccount extends BaseEntity{

    @Column(name = "acc_name",nullable = false,unique = true)
    private String name;

}
