package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.givenOrder.PurchaseGivenOrder;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface PurchaseGivenOrderRepository extends BaseRepository<PurchaseGivenOrder> {
}

