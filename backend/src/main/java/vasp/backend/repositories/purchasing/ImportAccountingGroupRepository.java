package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.ImportAccountingGroup;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface ImportAccountingGroupRepository extends BaseRepository<ImportAccountingGroup> {
    boolean existsByName(String name);
}
