package vasp.backend.repositories;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.CurrencyRateHistory;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface CurrencyRateHistoryRepository extends BaseRepository<CurrencyRateHistory> {
    Page<CurrencyRateHistory> findByCurrencyCodeOrderByDateDesc(String currencyCode, Pageable pageable);
}
