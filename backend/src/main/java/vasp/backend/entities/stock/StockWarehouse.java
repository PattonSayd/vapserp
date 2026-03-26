package vasp.backend.entities.stock;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Entity
@Table(name = "stock_warehouses")
@Getter
@Setter
public class StockWarehouse extends BaseEntity {

        @ManyToOne(fetch = FetchType.LAZY)
        @JoinColumn(name = "stock_id",nullable = false)
        private Stock stock;

        @ManyToOne(fetch = FetchType.LAZY,cascade = CascadeType.DETACH)
        @JoinColumn(name = "warehouse_id")
        private Warehouse warehouse;

        @Column(name = "min_level")
        private Long minLevel;

        @Column(name = "max_level")
        private Long  maxLevel;

        @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
        private boolean availableForOrder;

        @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
        private boolean availableForSale;

        @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
        private boolean availableForPurchase;

        @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
        private boolean availableForReturn;
}
