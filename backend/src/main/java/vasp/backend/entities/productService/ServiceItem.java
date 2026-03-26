package vasp.backend.entities.productService;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.tax.Tax;

@Entity
@Table(name = "services",
        indexes = {
                @Index(name = "idx_service_name", columnList = "name")
        })
@Getter
@Setter
public class ServiceItem extends BaseEntity {

    @Column(nullable = false, length = 50,unique = true)
    @NotEmptyOrNull
    private String code;

    @Column(nullable = false, length = 100)
    @NotEmptyOrNull
    private String name;

    @Column(name = "sit_foreign_name", length = 200)
    private String foreignName;

    @Column(name = "sit_tax_code", length = 100)
    private String taxCode;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sit_tax_id")
    private Tax tax;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sit_main_group_id")
    private ServiceItemMainGroup mainGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sit_sub_group_id")
    private ServiceItemSubGroup subGroup;

    @ManyToOne(fetch = FetchType.LAZY,optional = false)
    @JoinColumn(name = "sit_unit_id",nullable = false)
    private Unit unit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sit_sit_acc_id")
    private AccountingAccount accountingAccount;

    @Column(name = "sit_is_disabled",nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean isDisabled;


}
