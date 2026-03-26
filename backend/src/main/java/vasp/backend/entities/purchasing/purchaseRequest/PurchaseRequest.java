package vasp.backend.entities.purchasing.purchaseRequest;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.movement.MovementGroup;

import java.time.LocalDate;
import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "purchase_requests")
public class PurchaseRequest extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_movement_group1")
    private MovementGroup movementGroup1;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_movement_group2")
    private MovementGroup movementGroup2;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pred_movement_group3")
    private MovementGroup movementGroup3;

    @Column(name = "pred_date", nullable = false, columnDefinition = "DATE DEFAULT CURRENT_DATE")
    private LocalDate date = LocalDate.now();

    @Column(name = "pred_document_serial", length = 4, columnDefinition = "VARCHAR(4) DEFAULT ''")
    private String documentSerial = "";

    @Column(name = "pred_document_number")
    private Long documentNumber;

    @Column(name = "pred_external_document_no")
    private String externalDocumentNo;

    @Column(name = "pred_external_document_date")
    private LocalDate externalDocumentDate;

    @OneToMany(mappedBy = "purchaseRequest", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseRequestLine> lines;

}
