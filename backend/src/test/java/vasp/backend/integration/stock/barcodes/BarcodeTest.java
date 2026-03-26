package vasp.backend.integration.stock.barcodes;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class BarcodeTest extends BaseIntegrationTest {

    @Test
    public void testCreate() throws Exception {
        BarcodeTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testGetRandomData() throws Exception {
//       BarcodeTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
