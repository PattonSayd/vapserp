package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.FixedAsset;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface FixedAssetRepository extends BaseRepository<FixedAsset> {
    boolean existsByCode(String code);
}
