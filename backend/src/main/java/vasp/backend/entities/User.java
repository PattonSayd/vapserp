package vasp.backend.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.security.Role;
import vasp.backend.entities.security.user.UserGroup;
import vasp.backend.entities.stock.Warehouse;

import java.util.UUID;
import java.util.function.Supplier;

@Entity
@Table(name = "users", uniqueConstraints = {
        @UniqueConstraint(columnNames = {"username"})
})
@Getter
@Setter
public class User  {
    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @Column(length = 4, unique = true)
    private String docPrefix;

    @Column(nullable = false, length = 50, unique = true)
    private String username;

    @Column(nullable = false)
    private String password;

    @Column(length = 100)
    private String email;

    @Column(length = 100)
    private String fullName;

    @Column(nullable = false)
    private boolean active = true;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "role_id",nullable = false)
    private Role role;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "group_id")
    private UserGroup userGroup;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "warehouse_id")
    private Warehouse warehouse;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "bank_account_id")
    private BankAccount bankAccount;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "cash_account_id")
    private CashAccount cashAccount;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "project_id")
    private Project project;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "customer_id")
    private Customer customer;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "supplier_id")
    private Customer supplier;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "responsibility_center_id")
    private ResponsibilityCenter responsibilityCenter;


}