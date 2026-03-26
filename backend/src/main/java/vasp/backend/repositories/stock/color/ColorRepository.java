package vasp.backend.repositories.stock.color;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface ColorRepository extends BaseRepository<Color> {

    boolean existsByName(String name);
}