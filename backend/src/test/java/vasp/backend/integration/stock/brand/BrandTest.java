package vasp.backend.integration.stock.brand;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class BrandTest extends BaseIntegrationTest {

    @Test
    public void createBrand_shouldCreateSuccessfully() throws Exception {
        BrandTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createBrand_shouldFailWhenNameIsDuplicate() throws Exception {
        BrandTestHelper.createDuplicate(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomBrand_shouldReturnValidBrand() throws Exception {
        BrandTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
