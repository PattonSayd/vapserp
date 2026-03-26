package vasp.backend.repositories.stock.unit;

import aj.org.objectweb.asm.commons.Remapper;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface StockUnitRepository extends BaseRepository<StockUnit> {

    boolean existsByStock_IdAndUnit_Id(UUID stockId, UUID unitId);

    List<StockUnit> findByStock_IdAndUnit_Id(UUID id, UUID id1);

    Boolean existsByStock_IdAndMainUnit(UUID stockId, Boolean mainUnit);

    boolean existsByUnit_IdAndStock_Id(UUID unitId, UUID stockId);

    Boolean existsByUnit_Id(UUID unitId);
}
