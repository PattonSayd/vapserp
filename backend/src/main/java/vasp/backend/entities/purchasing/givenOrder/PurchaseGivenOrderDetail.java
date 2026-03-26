package vasp.backend.entities.purchasing.givenOrder;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.*;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.importFiles.ImportFile;
import vasp.backend.entities.purchasing.ClosingReason;
import vasp.backend.entities.purchasing.DeliveryType;
import vasp.backend.entities.purchasing.PurchaseColor;
import vasp.backend.entities.purchasing.PurchaseSize;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Getter
@Setter
@Entity
@Table(name = "given_order_details")
public class PurchaseGivenOrderDetail extends BaseEntity {

    @Column(name = "gord_line_number", nullable = false)
    private int lineNumber;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_id", nullable = false)
    private PurchaseGivenOrder purchaseGivenOrder;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_responsible_person_id")
    private Employee responsiblePerson;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "gord_item_type", nullable = false)
    private ItemtypeEnum itemtypeEnum;

    @Column(name = "gord_item_code", nullable = false)
    private UUID item;

    @Column(name = "gord_item_quantity", nullable = false)
    private BigDecimal quantity;

    @Column(name = "gord_unit_id", nullable = false)
    private UUID unitid;

    @Column(name = "gord_delivery_date")
    private LocalDate deliveryDate;

    @Column(name = "gord_init_price", nullable = false)
    private BigDecimal unitPrice;

    @Column(name = "gord_delivered_quantity", nullable = false)
    private BigDecimal deliveredQuantity;

    @Column(name = "gord_sub_total", nullable = false)
    private BigDecimal subTotal;

    @Column(name = "gord_discount", nullable = false)
    private BigDecimal discount;

    @Column(name = "gord_promotion_amount", nullable = false)
    private BigDecimal promotionAmount;

    @Column(name = "gord_gift_amount", nullable = false)
    private BigDecimal giftAmount;


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_tax_id")
    private Tax tax;

    @Column(
            name = "gord_vat_amount",
            nullable = false,
            precision = 19,   // total number of digits
            scale = 4         // digits after the decimal point
    )
    private BigDecimal vatAmount = BigDecimal.ZERO;


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_excise_tax_id")
    private Tax exciseTax;

    @Column(name = "gord_excise_tax_amount", nullable = false)
    private BigDecimal exciseTaxAmount;

    @Column(name = "gord_road_tax_amountt", nullable = false)
    private BigDecimal exciseRoadAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_omv_tax_id")
    private Tax omvTax;

    @Column(name = "gord_omv_tax_amount", nullable = false)
    private BigDecimal omvTaxAmount;


    @Column(name = "gord_net_amount", nullable = false)
    private BigDecimal omvNetAmount;


    @Column(name = "gord_description", nullable = false, length = 100)
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_warehouse_id")
    private Warehouse warehouse;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_user_id")
    private User user;


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_responsibility_center_id")
    private ResponsibilityCenter responsibilityCenter;


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_currency_id")
    private Currency currency;


    @Column(name = "gord_exchange_rate", nullable = false)
    private String exchangeRate;


    @Column(name = "gord_is_confirmed", nullable = false)
    private Boolean isConfirmed = false;

    @Column(name = "gord_is_close", nullable = false)
    private Boolean isClosed = false;


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_delivery_type_id")
    private DeliveryType deliveryType;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_purchase_request_id")
    private PurchaseRequest purchaseRequest;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_purchase_offer _id")
    private PurchaseOffer purchaseOffer;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_vat_type_id")
    private Tax vatType;


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_batch _id")
    private Batch batch;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_project _id")
    private Project project;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_approver _id")
    private User approverUser;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_closing_reason _id")
    private ClosingReason closingReason;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_import_file")
    private ImportFile importFile;

    @OneToMany(mappedBy = "purchaseGivenOrderDetail", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseColor> colors;

    @OneToMany(mappedBy = "purchaseGivenOrderDetail", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseSize> sizes;

}
