package vasp.backend.entities;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "expense_sub_groups",
        indexes = {
                @Index(name = "idx_expense_sub_group_name", columnList = "exp_sg_name")
        })
public class ExpenseSubGroup extends BaseEntity{

    @Column(name = "exp_sg_name",nullable = false,unique = true)
    private String name;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "exp_mg_id")
    private ExpenseMainGroup expenseMainGroup;

}
