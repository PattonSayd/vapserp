package vasp.backend.integration.warehouse;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class WarehouseTest extends BaseIntegrationTest {

    @Test
    public void createWarehouse_shouldCreateSuccessfully() throws Exception {
        WarehouseTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createWarehouse_shouldFailWhenNameIsDuplicate() throws Exception {
        WarehouseTestHelper.testDuplicateName(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createWarehouse_shouldFailWhenTotalAreaIsNull() throws Exception {
        WarehouseTestHelper.testNullTotalArea(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createWarehouse_shouldFailWhenTotalVolumeIsNull() throws Exception {
        WarehouseTestHelper.testNullTotalVolume(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createWarehouse_shouldFailWhenWarehouseTypeIsNull() throws Exception {
        WarehouseTestHelper.testNullWarehouseType(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomWarehouse_shouldReturnValidWarehouse() throws Exception {
        WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
