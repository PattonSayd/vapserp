package vasp.backend.entities.purchasing.purchaseRequest;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.*;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.purchasing.ClosingReason;
import vasp.backend.entities.purchasing.PurchaseColor;
import vasp.backend.entities.purchasing.PurchaseSize;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Getter
@Setter
@Entity
@Table(name = "purchase_request_lines")
public class PurchaseRequestLine extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_purchase_request_id", nullable = false)
    private PurchaseRequest purchaseRequest;

    @Column(name = "pred_delivery_date", nullable = false)
    private LocalDate deliveryDate;

    @Column(name = "pred_line_number", nullable = false)
    private int lineNumber;

    @Column(name = "pred_item_type", nullable = false)
    private ItemtypeEnum itemType;

    @Column(name = "pred_item_id", nullable = false)
    private UUID item;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_unit_id", nullable = false)
    private Unit unit;

    @Column(name = "pred_quantity", nullable = false)
    private BigDecimal quantity;

    @Column(name = "pred_delivered_quantity", nullable = false)
    private BigDecimal deliveredQuantity;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_warehouse_id", nullable = false)
    private Warehouse warehouse;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_responsibility_center_id")
    private ResponsibilityCenter responsibilityCenterId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_project_id")
    private Project project;

    @Column(name = "pred_description", length = 100)
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_batch_id")
    private Batch batch;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_requested_by")
    private Employee requestedBy;

    @Column(name = "pred_is_confirmed")
    private Boolean isConfirmed ;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_closing_reason_id")
    private ClosingReason closingReason;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_approver_user_id")
    private User approverUser;

    @Column(name = "pred_is_closed")
    private Boolean isClosed = false;

    @OneToMany(mappedBy = "purchaseRequestLine", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseColor> colors;

    @OneToMany(mappedBy = "purchaseRequestLine", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseSize> sizes;



}
