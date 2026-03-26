package vasp.backend.repositories.stock;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.Shelf;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface ShelfRepository extends BaseRepository<Shelf> {
    boolean existsByName(String name);
}
