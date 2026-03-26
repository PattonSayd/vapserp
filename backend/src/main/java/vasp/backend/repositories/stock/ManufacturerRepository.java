package vasp.backend.repositories.stock;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.Manufacturer;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface ManufacturerRepository extends BaseRepository<Manufacturer> {
    boolean existsByName(String name);
}
