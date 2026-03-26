package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.PurchaseOrder;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface PurchaseOfferRepository extends BaseRepository<PurchaseOffer> {
}

