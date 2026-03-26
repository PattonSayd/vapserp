package vasp.backend.entities.movement;

import jakarta.persistence.*;
import jakarta.validation.constraints.DecimalMin;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import vasp.backend.entities.*;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;
import vasp.backend.enums.movement.StockTransactionType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Entity
@Table(
        name = "stock_movement_lines",
        indexes = {
                @Index(
                        name = "idx_stock_movements_doc_serial_number_type_line",
                        columnList = "smv_stock_movement_id,  smv_line_number"
                )
        },
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "uq_stock_movements_doc_line",
                        columnNames = {"smv_stock_movement_id", "smv_line_number"}
                )
        }
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class StockMovementLine extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_stock_movement_id")
    private StockMovement stockMovement;

    @Column(name = "smv_line_number", nullable = false)
    private Integer lineNumber;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "smv_stock_transaction_type", nullable = false)
    private StockTransactionType transactionType;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "smv_movement_type", nullable = false)
    private StockMovementType movementType;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "smv_document_type", nullable = false)
    private StockDocumentType documentType;

    @Column(name = "smv_delivery_date")
    private LocalDate deliveryDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_product_id")
    private Stock stock;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_to_warehouse_id")
    private Warehouse toWarehouse;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_from_warehouse_id")
    private Warehouse fromWarehouse;

    //TODO: Could be NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_transaction_currency")
    private Currency currency;   // Could map to Currency entity

    @Column(name = "smv_exchange_rate", nullable = false)
    private BigDecimal exchangeRate = BigDecimal.ONE;

    @DecimalMin(value = "0.0001", message = "Quantity must be greater than zero")
    @Column(name = "smv_quantity", nullable = false)
    private BigDecimal quantity;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_stock_unit_id")
    private StockUnit unit;

    @Column(name = "smv_unit_price")
    private BigDecimal unitPrice;

    @Column(name = "smv_sub_total")
    private BigDecimal subTotal;

    @Column(name = "smv_discount_amount")
    private BigDecimal discountAmount;


    @Column(name = "smv_promotion_amount")
    private BigDecimal promotionAmount;

    @Column(name = "smv_gift_amount")
    private BigDecimal giftAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_vat_type_id")
    private Tax vatType;               // FK -> Tax

    @Column(name = "smv_vat_amount")
    private BigDecimal vatAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_excise_tax_type_id")
    private Tax exciseTaxType;        // FK -> Tax

    @Column(name = "smv_excise_tax_amount")
    private BigDecimal exciseTaxAmount;

    @Column(name = "smv_road_tax_amount")
    private BigDecimal roadTaxAmount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_omv_tax_type")
    private Tax omvTaxType;              // FK -> Tax

    @Column(name = "smv_omv_tax_amount")
    private BigDecimal omvTaxAmount;

    @Column(name = "smv_net_amount")
    private BigDecimal netAmount;

    @Column(name = "smv_cost_price")
    private BigDecimal costPrice;

    @Column(name = "smv_net_weight")
    private BigDecimal netWeight;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_batch_id")
    private Batch batch;                 

    @Column(name = "smv_line_description", length = 100)
    private String lineDescription;

    @Column(name = "smv_order_id")
    private UUID orderId;                    // FK -> Orders

    /// Cari Hesap Hareketleri Baglanti
    @Column(name = "smv_invoice_id")
    private UUID invoiceId;                  // FK -> Invoices

    @Column(name = "smv_return_request_id")
    private UUID returnRequestId;            // FK -> ReturnRequests

    @Column(name = "smv_reservation_id")
    private UUID reservationId;              // FK -> Reservations
    /// Satin-alma teleb ID
    @Column(name = "smv_purchase_request_id")
    private UUID purchaseRequestId;          // FK -> PurchaseRequests

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_project_id")
    private Project project;                  // FK -> Projects

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_price_type_id")
    private PriceType priceType;                // FK -> PriceLists

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_shipping_warehouse_id")
    private Warehouse shippingWarehouse;        // FK -> Warehouses

    @Column(name = "smv_shipping_delivered")
    private boolean delivered;

    @Column(name = "smv_work_center_id")
    private UUID workCenterId;               // FK -> WorkCenters

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_responsibility_center_id")
    private ResponsibilityCenter responsibilityCenter;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_sales_person_id")
    private Employee salesPerson;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_expense_id")
    private Expense expense;              // FK -> SalesPersons     // FK -> SalesPersons

    @OneToMany(mappedBy = "stockMovementLine", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SizeMovement> sizes;

    @OneToMany(mappedBy = "stockMovementLine", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SerialNumberMovement> serialNumbers;

    @OneToMany(mappedBy = "stockMovementLine", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ColorMovement> colors;

}
