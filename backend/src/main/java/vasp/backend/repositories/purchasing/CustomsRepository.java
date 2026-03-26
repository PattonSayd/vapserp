package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.importFiles.Customs;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface CustomsRepository extends BaseRepository<Customs> {
    boolean existsByName(String name);
}
