package vasp.backend.entities.purchasing.givenOrder;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.customer.Address;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.movement.MovementGroup;

import java.time.LocalDate;
import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "given_order")
public class PurchaseGivenOrder extends BaseEntity {

    @ManyToOne
    @JoinColumn(name = "gord_movement_group1")
    private MovementGroup movementGroup1;

    @ManyToOne
    @JoinColumn(name = "gord_movement_group2")
    private MovementGroup movementGroup2;

    @ManyToOne
    @JoinColumn(name = "gord_movement_group3")
    private MovementGroup movementGroup3;

    @Column(name = "gord_order_date", nullable = false, columnDefinition = "DATE DEFAULT CURRENT_DATE")
    private LocalDate date = LocalDate.now();

    @Column(name = "gord_document_serial", length = 4)
    private String documentSerial;

    @Column(name = "gord_document_number")
    private Long documentNumber;

    @Column(name = "gord_external_document_no", length = 50)
    private String externalDocumentNo;

    @Column(name = "gord_external_document_date")
    private LocalDate externalDocumentDate;

    @ManyToOne
    @JoinColumn(name = "gord_supplier_id")
    private Customer supplier;

    @ManyToOne
    @JoinColumn(name = "gord_adress_id")
    private Address address;

    @OneToMany(mappedBy = "purchaseGivenOrder", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseGivenOrderDetail> lines;
}
