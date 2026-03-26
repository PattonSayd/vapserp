package vasp.backend.repositories;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface ResponsibilityCenterRepository extends BaseRepository<ResponsibilityCenter> {

    boolean existsByName(String name);
}
