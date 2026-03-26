package vasp.backend.entities.movement;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;
import vasp.backend.entities.purchasing.InterWarehouseOrderLine;
import vasp.backend.entities.purchasing.PurchaseReturnRequestLine;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.movement.MovementType;

import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "size_movements")
public class SizeMovement {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stock_movement_line_id")
    private StockMovementLine stockMovementLine;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "size_id")
    private Size size;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "from_warehouse_id")
    private Warehouse fromWarehouse;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "to_warehouse_id")
    private Warehouse toWarehouse;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stock_id")
    private Stock stock;

    @Column(name = "quantity")
    private BigDecimal quantity;

    @Column(nullable = false, name = "type", length = 3)
    @Enumerated(EnumType.ORDINAL)
    private MovementType type;



}
