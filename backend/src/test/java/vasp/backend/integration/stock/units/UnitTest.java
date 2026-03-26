package vasp.backend.integration.stock.units;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class UnitTest extends BaseIntegrationTest {

    @Test
    public void createUnit_shouldCreateWarehouseSuccessfully() throws Exception {
        UnitTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createUnit_shouldFailWhenCodeIsDuplicate() throws Exception {
        UnitTestHelper.createDuplicateCode(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomUnit_shouldReturnValidUnit() throws Exception {
       UnitTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
