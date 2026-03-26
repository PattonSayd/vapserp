package vasp.backend.repositories.stock.size;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface SizeGroupRepository extends BaseRepository<SizeGroup> {

    boolean existsByName(String sizeName);

    SizeGroup findByName(String sizeName);
}
