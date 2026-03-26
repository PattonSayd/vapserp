package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.FixedAssetsAccountingGroup;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface FixedAssetsAccountingGroupRepository extends BaseRepository<FixedAssetsAccountingGroup> {
    boolean existsByName(String name);
}
