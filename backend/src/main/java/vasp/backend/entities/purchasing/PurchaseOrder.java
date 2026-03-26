package vasp.backend.entities.purchasing;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.User;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.JoinColumn;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.time.LocalDate;
import java.util.UUID;

@Getter
@Setter
@Entity
@Table(name = "purchase_orders", indexes = {
    @Index(name = "idx_prof_document_number", columnList = "document_number")
})
public class PurchaseOrder extends BaseEntity {

    @Column(name = "version_no", nullable = false)
    private int versionNo;

    @Column(name = "document_serie", length = 4)
    private String documentSerial;

    @Column(name = "document_number")
    private Integer documentNumber;

    @Column(name = "date", nullable = false)
    private LocalDate date;

    @Column(name = "external_document_no", length = 4)
    private String externalDocumentNo;

    @Column(name = "external_document_date")
    private LocalDate externalDocumentDate;

    @Column(name = "account_code", nullable = false)
    private String accountCode;

    // LINE fields
    @Column(name = "delivery_date")
    private LocalDate deliveryDate;

    @Column(name = "delivery_type")
    private Integer deliveryType;

    @Column(name = "line_no", nullable = false)
    private int lineNo;

    @Column(name = "item_type", nullable = false)
    private ItemtypeEnum itemType;

    @Column(name = "item_code", nullable = false)
    private UUID itemCode;

    @Column(name = "quantity", nullable = false)
    private double quantity;

    @ManyToOne
    @JoinColumn(name = "unit_it", nullable = false)
    private Unit unitId;

    @Column(name = "unit_price", nullable = false)
    private double unitPrice;

    @Column(name = "sub_total", nullable = false)
    private double subTotal;

    @Column(name = "discount", nullable = false)
    private double discount;

    @Column(name = "promotion_amount", nullable = false)
    private double promotionAmount;

    @Column(name = "gift_amount", nullable = false)
    private double giftAmount;

    @Column(name = "vat_type_id", nullable = false)
    private UUID vatTypeId;

    @Column(name = "vat_amount", nullable = false)
    private double vatAmount;

    @Column(name = "excise_tax_type_id", nullable = false)
    private UUID exciseTaxTypeId;

    @Column(name = "excise_tax_amount", nullable = false)
    private double exciseTaxAmount;

    @Column(name = "road_tax_amount", nullable = false)
    private double roadTaxAmount;

    @Column(name = "omv_tax_type", nullable = false)
    private UUID omvTaxType;

    @Column(name = "omv_tax_amount", nullable = false)
    private double omvTaxAmount;

    @Column(name = "net_amount", nullable = false)
    private double netAmount;

    @Column(name = "currency_type", nullable = false)
    private UUID currencyType;

    @Column(name = "exchange_rate")
    private Double exchangeRate = 1.0;

    @ManyToOne
    @JoinColumn(name = "project_id", nullable = false)
    private Project project;

    @ManyToOne
    @JoinColumn(name = "responsibility_center_id", nullable = false)
    private ResponsibilityCenter responsibilityCenter;

    @ManyToOne
    @JoinColumn(name = "responsible_person")
    private User responsiblePerson;

    @Column(name = "description", length = 100)
    private String description;

    @ManyToOne
    @JoinColumn(name = "purchase_request_id")
    private PurchaseRequest purchaseRequestId;

    @Column(name = "is_confirmed")
    private Boolean isConfirmed = true;

    @ManyToOne
    @JoinColumn(name = "approver_user")
    private User approverUser;

    @Column(name = "is_closed")
    private Boolean isClosed = false;

    @Column(name = "sizes")
    private String sizes;

    @Column(name = "colors")
    private String colors;
}

