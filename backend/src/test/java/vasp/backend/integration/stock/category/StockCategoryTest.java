package vasp.backend.integration.stock.category;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class StockCategoryTest extends BaseIntegrationTest {

    @Test
    public void testCreateWarehouse() throws Exception {
        StockCategoryTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testGetRandomData() throws Exception {
       StockCategoryTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
