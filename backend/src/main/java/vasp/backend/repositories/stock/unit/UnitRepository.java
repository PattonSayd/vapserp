package vasp.backend.repositories.stock.unit;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.Unit;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;

@Repository
public interface UnitRepository extends BaseRepository<Unit> {
    List<Unit> findByCode(String code);

    boolean existsByCode(String code);
}
