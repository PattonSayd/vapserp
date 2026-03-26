package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.FixedAssetsMainGroup;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface FixedAssetsMainGroupRepository extends BaseRepository<FixedAssetsMainGroup> {
    boolean existsByName(String name);
}
