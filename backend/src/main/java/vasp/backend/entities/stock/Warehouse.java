package vasp.backend.entities.stock;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.enums.WarehouseEnum;
import vasp.backend.enums.WarehouseType;

import java.math.BigDecimal;

@Entity
@Table(name = "warehouses",
        indexes = {
                @Index(name = "idx_warehouse_name", columnList = "name")
        })
@Getter
@Setter
public class Warehouse  extends BaseEntity {

    @Column(nullable = false, length = 200,unique = true)
    private String name;

    @Column(name = "type")
    private WarehouseType type;

    @JoinColumn(name = "responsibility_center_id")
    @ManyToOne(fetch = FetchType.LAZY)
    private ResponsibilityCenter responsibilityCenter;

    @Column(name = "tel_number", length = 200)
    private String telNumber;

    @Column(name = "address", length = 200)
    private String address;

    private String longitude;

    private String latitude;

    @Column(name = "total_area")
    private BigDecimal totalArea;

    @Column(name = "total_volume")
    private BigDecimal totalVolume;

    @Column(name = "allow_negative_stock")
    @Enumerated(EnumType.ORDINAL)
    private WarehouseEnum warehouseEnum;



}
