package vasp.backend.integration.stock.subGroup;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class StockSubGroupTest extends BaseIntegrationTest {

    /**
     * Test creating a stock sub-group.
     */
    @Test
    public void test_stockSubGroup_create() throws Exception {
        StockSubGroupTestHelper.createSubGroup(mockMvc, objectMapper, authHeader());
    }

    /**
     * Test creating a stock sub-group with duplicate main group and name.
     */
    @Test
    public void test_stockSubGroup_create_with_duplicateMainGroup_and_name() throws Exception {
        StockSubGroupTestHelper.createSubGroupWithDuplicateMainGroupName(mockMvc, objectMapper, authHeader());
    }

    /**
     * Test creating a stock sub-group with a null main group.
     */
    @Test
    public void test_stockSubGroup_create_with_nullMainGroup() throws Exception {
        StockSubGroupTestHelper.testNullMainGroup(mockMvc, objectMapper, authHeader());
    }
}
