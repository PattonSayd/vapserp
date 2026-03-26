package vasp.backend.repositories.customer;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.customer.AdditionalDetail;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface AdditionalDetailRepository extends BaseRepository<AdditionalDetail> {
}
