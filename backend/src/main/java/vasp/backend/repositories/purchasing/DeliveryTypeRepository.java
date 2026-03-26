package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.DeliveryType;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface DeliveryTypeRepository extends BaseRepository<DeliveryType> {
    boolean existsByName(String dtyName);
}

