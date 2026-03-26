package vasp.backend.repositories.customer;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.customer.CustomerMainGroup;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface CustomerMainGroupRepository extends BaseRepository<CustomerMainGroup> {
    boolean existsByNameIgnoreCase(String name);
}
