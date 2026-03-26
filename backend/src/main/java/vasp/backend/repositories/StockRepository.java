package vasp.backend.repositories;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockMainGroup;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface StockRepository extends BaseRepository<Stock>, JpaSpecificationExecutor<Stock> {


    boolean existsByCode(String code);

    @Query(value = "SELECT * FROM stocks ORDER BY RANDOM() LIMIT 1", nativeQuery = true)
    Optional<Stock> findRandomStock();



    @Query("SELECT s.mainGroup FROM StockSubGroup s WHERE s.id = :subGroupId")
    Optional<StockMainGroup> findMainGroupBySubGroupId(@Param("subGroupId") UUID subGroupId);
}
