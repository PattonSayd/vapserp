package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.stock.Warehouse;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "purchase_return_request")
public class PurchaseReturnRequest extends BaseEntity {

    // ===== HEADER FIELDS =====

    @Column(name = "prr_date", nullable = false)
    private LocalDate date = LocalDate.now(); // Default: GETDATE.DATE

    @Column(name = "prr_delivery_date")
    private LocalDate deliveryDate; // Default: NULL

    @Column(name = "prr_document_serial", length = 4, nullable = false)
    private String documentSerial = ""; // Default: string.Empty

    @Column(name = "prr_document_number", nullable = false)
    private Long documentNumber;

    @Column(name = "prr_external_doc_no")
    private String externalDocNo; // Default: NULL

    @Column(name = "prr_external_doc_date")
    private LocalDate externalDocDate; // Default: NULL

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "prr_supplier_id", nullable = false)
    private Customer supplier; // /api/customer/list

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "prr_warehouse_id", nullable = false)
    private Warehouse warehouse; // /api/warehouse/list

    // ===== LINE RELATION =====
    @OneToMany(mappedBy = "purchaseReturnRequest", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<PurchaseReturnRequestLine> lines = new ArrayList<>();
}