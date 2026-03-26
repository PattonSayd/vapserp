package vasp.backend.entities.purchasing.purchaseOffer;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.*;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.purchasing.DeliveryType;
import vasp.backend.entities.purchasing.PurchaseColor;
import vasp.backend.entities.purchasing.PurchaseSize;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Getter
@Setter
@Entity
@Table(name = "purchase_offer_lines")
public class PurchaseOfferLine extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_purchase_request_id", nullable = false)
    private PurchaseOffer purchaseOffer;

    @Column(name = "prof_delivery_date")
    private LocalDate deliveryDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_delivery_type")
    private DeliveryType deliveryType;

    @Column(name = "prof_line_number", nullable = false)
    private int lineNumber;

    @Column(
            name = "prof_item_type",
            nullable = false,
            columnDefinition = "INT DEFAULT 0"
    )
    private ItemtypeEnum itemType;

    @Column(name = "prof_item_code", nullable = false)
    private UUID itemCode;

    @Column(name = "prof_unit_id", nullable = false)
    private UUID unit;

    @Column(name = "prof_quantity", nullable = false)
    private BigDecimal quantity;

    @Column(name = "prof_unit_price", nullable = false)
    private BigDecimal unitPrice;

    @Column(name = "prof_sub_total", nullable = false)
    private BigDecimal subTotal;

    @Column(name = "prof_discount", nullable = false)
    private BigDecimal discount;

    @Column(name = "prof_net", nullable = false)
    private BigDecimal netAmount;

    @Column(name = "prof_promotion_amount", nullable = false)
    private BigDecimal promotionAmount;

    @Column(name = "prof_gift_amount", nullable = false)
    private BigDecimal giftAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_tax_id")
    private Tax tax;

    @Column(name = "prof_vat_amount", nullable = false)
    private BigDecimal vatAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_excise_tax_type_id")
    private Tax exciseTax;

    @Column(name = "prof_excies_tax_amount", nullable = false)
    private BigDecimal exciseTaxAmount;

    @Column(name = "prof_road_tax_amount", nullable = false)
    private BigDecimal roadTaxAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_omv_tax_type_id")
    private Tax omvTaxType;

    @Column(name = "prof_omv_tax_amount", nullable = false)
    private BigDecimal omvTaxAmount;

    @Column(name = "prof_omv_net_amount", nullable = false)
    private BigDecimal omvNetAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_currency_id", nullable = false)
    private Currency currency;

    @Column(name = "prof_exhange_rate")
    private BigDecimal exchangeRate = BigDecimal.ONE;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_project_id")
    private Project project;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_responsibility_center_id", nullable = false)
    private ResponsibilityCenter  responsibilityCenter;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_responsible_person")
    private Employee  responsibleEmployee;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_employee_id")
    private Employee  employee;

    @Column(name = "prof_description")
    private String  description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_purchase_id")
    private PurchaseRequest purchaseRequest;

    @Column(name = "prof_is_confirmed")
    private boolean isConfirmed ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prof_approver_user_id")
    private User approverUser;

    @Column(name = "prof_is_closed")
    private boolean isClosed;

    @OneToMany(mappedBy = "purchaseOfferLine", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseColor> colors;

    @OneToMany(mappedBy = "purchaseOfferLine", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseSize> sizes;

}
