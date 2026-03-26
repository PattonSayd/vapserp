package vasp.backend.repositories.stock;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockPriceHistory;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface StockPriceHistoryRepository extends BaseRepository<StockPriceHistory>, JpaSpecificationExecutor<StockPriceHistory> {
}
