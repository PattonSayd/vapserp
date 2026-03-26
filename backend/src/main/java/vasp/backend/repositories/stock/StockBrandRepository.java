package vasp.backend.repositories.stock;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockBrand;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface StockBrandRepository extends BaseRepository<StockBrand> {
    boolean existsByName(String name);

    StockBrand findByName(String name);
}
