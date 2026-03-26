package vasp.backend.entities.customer;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.Currency;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.customer.BusinessType;
import vasp.backend.enums.customer.PartyType;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "customers",
        indexes = {
                @Index(name = "idx_customer_code", columnList = "code")
        })
@Getter
@Setter
public class Customer extends BaseEntity {

    @Column(nullable = false, length = 20, unique = true)
    private String code;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(length = 20)
    private String tin;

    @Column(nullable = false)
    @Enumerated(EnumType.ORDINAL)
    private PartyType partyType;

    @Column(nullable = false)
    @Enumerated(EnumType.ORDINAL)
    private BusinessType businessType = BusinessType.BUY_SELL;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "currency_id")
    private Currency currency;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "omv_tax_type")
    private Tax omvTaxType;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean chainOfStores = false;

    @OneToMany(mappedBy = "customer", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<StoreBranch> branches = new ArrayList<>();

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "representative_id")
    private Employee representative;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "main_group_id")
    private CustomerMainGroup mainGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sub_group_id")
    private CustomerSubGroup subGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "region_id")
    private Area region;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "price_type_id")
    private PriceType priceType;

    @OneToMany(mappedBy = "customer", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<Address> addresses = new ArrayList<>();

    @OneToMany(mappedBy = "customer", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<AdditionalDetail> additionalDetails = new ArrayList<>();
}
