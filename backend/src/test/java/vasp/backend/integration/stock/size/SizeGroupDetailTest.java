package vasp.backend.integration.stock.size;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class SizeGroupDetailTest extends BaseIntegrationTest {


    @Test
    public void testCreateColorGroupDetail() throws Exception {
        SizeGroupDetailTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testGetColorGroupDetailRandom() throws Exception {
        SizeGroupDetailTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
