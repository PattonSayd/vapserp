package vasp.backend.entities.purchasing.purchaseOffer;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

import java.time.LocalDate;
import java.util.List;

@Getter
@Setter
@Entity
@Table(name = "purchase_offers")
public class PurchaseOffer extends BaseEntity {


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

    @Column(name = "pred_account_code")
    private String accountCode;

    @OneToMany(mappedBy = "purchaseOffer", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<PurchaseOfferLine> lines;

}
