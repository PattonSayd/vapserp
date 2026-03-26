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
@Table(name = "expense_main_groups",
        indexes = {
                @Index(name = "idx_expense_main_group_name", columnList = "exp_mg_name")
        })
public class ExpenseMainGroup extends BaseEntity{
    @Column(name = "exp_mg_name",nullable = false,unique = true)
    private String name;
}
