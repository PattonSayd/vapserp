package vasp.backend.repositories;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockMainGroup;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;

@Repository
public interface StockMainGroupRepository extends BaseRepository<StockMainGroup> {


    List<StockMainGroup> findByName(String name);

    boolean existsByName(String name);

}
