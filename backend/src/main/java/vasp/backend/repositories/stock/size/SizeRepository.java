package vasp.backend.repositories.stock.size;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface SizeRepository extends BaseRepository<Size> {

    boolean existsByName(String value);

    Size findByName(String name);
}
