package vasp.backend.integration.stock.manufacturer;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class ManufacturerTest extends BaseIntegrationTest {

    @Test
    public void createManufacturer_shouldCreateSuccessfully() throws Exception {
        ManufacturerTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createManufacturer_withDuplicateName_shouldCreateSuccessfully() throws Exception {
        ManufacturerTestHelper.createDuplicate(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomManufacturer_shouldReturnValidManufacturer() throws Exception {
        ManufacturerTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
