package vasp.backend.repositories.customer;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.customer.StoreBranch;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface StoreBranchRepository extends BaseRepository<StoreBranch> {
    boolean existsByCodeIgnoreCase(String code);
}
