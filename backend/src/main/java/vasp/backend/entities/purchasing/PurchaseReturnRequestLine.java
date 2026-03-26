package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.*;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.movement.ColorMovement;
import vasp.backend.entities.movement.SizeMovement;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;

import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "purchase_return_request_line")
public class PurchaseReturnRequestLine extends BaseEntity {

    // ===== RELATION TO HEADER =====
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "prr_header_id", nullable = false)
    private PurchaseReturnRequest purchaseReturnRequest;

    // ===== LINE FIELDS =====

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "prr_stock_id", nullable = false)
    private Stock product; // /api/stock/list

    @Column(name = "prr_quantity", nullable = false)
    private Double quantity; // Must be > 0

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "prr_unit_id", nullable = false)
    private StockUnit unit; // /api/stock/stock-unit/list

    @Column(name = "prr_unit_price", nullable = false)
    private Double unitPrice = 0.0; // >=0

    @Column(name = "prr_sub_total", nullable = false)
    private Double subTotal = 0.0; // >=0

    @Column(name = "prr_discount_amount", nullable = false)
    private Double discountAmount = 0.0; // >=0

    @Column(name = "prr_expense_amount", nullable = false)
    private Double expenseAmount = 0.0; // >=0

    @Column(name = "prr_total", nullable = false)
    private Double total = 0.0; // >=0

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_price_type_id")
    private PriceType priceType; // /api/price/price-type/list

    @Column(name = "prr_returned_quantity", nullable = false)
    private Double returnedQuantity = 0.0; // >=0 AND <= quantity

    @Column(name = "prr_description", length = 100)
    private String description; // NULL

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "prr_currency_id", nullable = false)
    private Currency currency; // /api/currency/list

    @Column(name = "prr_exchange_rate", nullable = false)
    private Double exchangeRate = 1.0; // Default 1

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_responsibility_center_id")
    private ResponsibilityCenter responsibilityCenter; // /api/responsibility-center/list

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_project_id")
    private Project project; // /api/project/list

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_batch_id")
    private Batch batch; // /api/batch/list

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_responsible_person_id")
    private Employee responsiblePerson; // /api/employee/list

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_approver_user_id")
    private User approverUser; // /api/admin/user/list

    @Column(name = "prr_is_closed_flag")
    private Boolean isClosedFlag = false; // Default FALSE

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_closing_reason_id")
    private ClosingReason closingReason;

    @OneToMany(mappedBy = "purchaseReturnRequestLine", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseSize> sizes;

    @OneToMany(mappedBy = "purchaseReturnRequestLine", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseColor> colors;
}
