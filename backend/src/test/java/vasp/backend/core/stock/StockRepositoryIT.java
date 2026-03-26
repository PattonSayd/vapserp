package vasp.backend.core.stock;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.test.context.ActiveProfiles;
import vasp.backend.entities.stock.Stock;
import vasp.backend.enums.stock.ProductType;
import vasp.backend.repositories.StockRepository;

import java.time.Instant;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
@ActiveProfiles("test")
class StockRepositoryIT {

    @Autowired
    private StockRepository stockRepository;

    @Test
    void insert_stock_real_h2_success() {
        Stock s = new Stock();
        s.setName("Repo Test Stock");
        s.setCode("REPO-STK-001");
        s.setType(ProductType.INVOICE_PRODUCT);
        s.setCreatedAt(Instant.now());

        Stock saved = stockRepository.save(s);

        assertThat(saved.getId()).isNotNull();
        assertThat(stockRepository.existsByCode("REPO-STK-001")).isTrue();
    }
}
