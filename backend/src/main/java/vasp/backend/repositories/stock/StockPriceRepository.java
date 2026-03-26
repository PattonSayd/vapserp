package vasp.backend.repositories.stock;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockPrice;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface StockPriceRepository extends BaseRepository<StockPrice>, JpaSpecificationExecutor<StockPrice> {
    List<StockPrice> findByStockId(UUID id);

    List<StockPrice> findByStockCode(String stockCode);

    Optional<StockPrice> findByStockIdAndPriceTypeIdAndUnitIdAndCurrencyId(UUID stockId, UUID priceTypeId, UUID unitId, UUID currencyId);

    @Query("SELECT sp FROM StockPrice sp JOIN sp.priceType pt JOIN pt.expression e WHERE sp.stock.id = :stockId AND e.ctPriceType.id = :priceTypeId AND sp.unit.id = :unitId AND sp.currency.id = :currencyId")
    List<StockPrice> findDependentPrices(UUID stockId, UUID priceTypeId, UUID unitId, UUID currencyId);


    Optional<StockPrice> findByStockIdAndPriceTypeId(UUID stockId, UUID priceTypeId);

}
