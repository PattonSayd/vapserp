package vasp.backend.repository.stock;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockImage;

import java.util.List;
import java.util.UUID;

@Repository
public interface StockImageRepository extends JpaRepository<StockImage, UUID> {

    List<StockImage> findByStockIdOrderByDisplayOrderAsc(UUID stockId);
    
    List<StockImage> findByStockIdAndIsPrimaryTrue(UUID stockId);
}
