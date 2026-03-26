package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.stock.Warehouse;

import java.time.LocalDate;
import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "inter_warehouse_order")
public class InterWarehouseOrder extends BaseEntity {

    @Column(name = "iwo_date", nullable = false)
    private LocalDate date = LocalDate.now(); // Default: GETDATE.DATE

    @Column(name = "iwo_delivery_date")
    private LocalDate deliveryDate; // Default: iwo_Date

    @Column(name = "iwo_document_serial", length = 4, nullable = false)
    private String documentSerial = ""; // Default: string.Empty

    @Column(name = "iwo_document_number", nullable = false)
    private Long documentNumber;

    @Column(name = "iwo_external_doc_no")
    private String externalDocNo; // Default: NULL

    @Column(name = "iwo_external_doc_date")
    private LocalDate externalDocDate; // Default: NULL

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "iwo_from_warehouse_id", nullable = false)
    private Warehouse fromWarehouse;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "iwo_to_warehouse_id", nullable = false)
    private Warehouse toWarehouse;

    @OneToMany(mappedBy = "interWarehouseOrder", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<InterWarehouseOrderLine> lines;
}