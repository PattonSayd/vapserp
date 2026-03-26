package vasp.backend.repositories.stock;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockGroup;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface StockGroupRepository  extends BaseRepository<StockGroup> {
}
