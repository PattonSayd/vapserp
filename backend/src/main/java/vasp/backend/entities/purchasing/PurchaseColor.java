package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.UuidGenerator;
import vasp.backend.entities.purchasing.givenOrder.PurchaseGivenOrderDetail;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOfferLine;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequestLine;
import vasp.backend.entities.stock.color.Color;

import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "purchase_colors")
public class PurchaseColor {

    @Id
    @GeneratedValue
    @UuidGenerator
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_line_id")
    private PurchaseReturnRequestLine purchaseReturnRequestLine;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prr_offer_id")
    private PurchaseOfferLine purchaseOfferLine;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gord_detail_id")
    private PurchaseGivenOrderDetail purchaseGivenOrderDetail;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pr_line_id")
    private PurchaseRequestLine purchaseRequestLine;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iwo_line_id")
    private InterWarehouseOrderLine interWarehouseOrderLine;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "color_id")
    private Color color;

    @Column(name = "quantity")
    private BigDecimal quantity;


}
