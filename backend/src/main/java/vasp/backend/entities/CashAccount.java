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
@Table(name = "cash_accounts",
        indexes = {
                @Index(name = "idx_cash_account_name", columnList = "name")
        })
public class CashAccount extends BaseEntity{

    @Column(nullable = false, length = 20, unique = true)
    private String name;

}
