package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.PurchaseOrder;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface PurchaseOrderRepository extends BaseRepository<PurchaseOrder> {
}

