package vasp.backend.repositories;

import vasp.backend.entities.area.Area;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;
import java.util.UUID;

public interface AreaRepository extends BaseRepository<Area> {

    Optional<Area> findByParentId(UUID parentId);

    boolean existsByCode(String code);

    Optional<Area> findByCode(String code);
}
