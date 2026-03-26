package vasp.backend.repositories.stock.color;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.repositories.security.BaseRepository;


@Repository
public interface ColorGroupRepository extends BaseRepository<ColorGroup> {

    boolean existsByName(String name);
}