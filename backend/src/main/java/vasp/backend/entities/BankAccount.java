package vasp.backend.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "bank_accounts",
        indexes = {
                @Index(name = "idx_bank_account_name", columnList = "name")
        })
public class BankAccount extends BaseEntity{

    @Column(nullable = false, length = 20, unique = true)
    private String name;

}
