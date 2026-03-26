package vasp.backend.repositories.purchasing;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.InterWarehouseOrder;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface InterWarehouseOrderRepository extends BaseRepository<InterWarehouseOrder>, JpaSpecificationExecutor<InterWarehouseOrder> {
}
