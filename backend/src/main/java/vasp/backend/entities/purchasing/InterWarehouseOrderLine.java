package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.movement.ColorMovement;
import vasp.backend.entities.movement.SizeMovement;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;

import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "inter_warehouse_order_line")
public class InterWarehouseOrderLine extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_order")
    private InterWarehouseOrder interWarehouseOrder;

    @Column(name = "iwo_line_no", nullable = false)
    private Integer lineNo; // Default: 1++

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_stock_id", nullable = false)
    private Stock product;

    @Column(name = "iwo_quantity", nullable = false)
    private Double quantity; // Must be > 0

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_unit_id", nullable = false)
    private StockUnit unit;

    @Column(name = "iwo_unit_price", nullable = false)
    private Double unitPrice = 0.0; // Must be >= 0

    @Column(name = "iwo_amount", nullable = false)
    private Double amount = 0.0; // Must be >= 0

    @Column(name = "iwo_delivered_quantity")
    private Double deliveredQuantity = 0.0; // Must be >=0 and <= quantity

    @Column(name = "iwo_description", length = 100)
    private String description; // Default: NULL

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_purchase_request_id")
    private PurchaseRequest purchaseRequest; // Default: NULL

    @Column(name = "iwo_is_closed")
    private Boolean isClosed = false; // Default: FALSE

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_closing_reason_id")
    private ClosingReason closingReason; // Default: NULL

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_project_id")
    private Project project; // Default: NULL

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_responsibility_center_id")
    private ResponsibilityCenter responsibilityCenter; // Default: NULL

    @OneToMany(mappedBy = "interWarehouseOrderLine", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<PurchaseSize> sizes;

    @OneToMany(mappedBy = "interWarehouseOrderLine", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<PurchaseColor> colors;
}
