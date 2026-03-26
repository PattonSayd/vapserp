package vasp.backend.repositories.stock;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockCategory;
import vasp.backend.entities.stock.StockBrand;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface StockCategoryRepository extends BaseRepository<StockCategory> {

    /** Check if a StockBrand exists by its name.
     *
     * @param name
     * @return Boolean
     */
    boolean existsByName(String name);

    StockCategory findByName(String name);
}
