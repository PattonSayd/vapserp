package vasp.backend.integration.stock.mainGroup;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class StockMainGroupTest extends BaseIntegrationTest {

    @Test
    public void test_stockMainGroup_get_list() throws Exception {
        StockMainGroupTestHelper.getMainGroupList(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void test_stockMainGroup_create_with_duplicate_name_Should_Throw_error() throws Exception {
        StockMainGroupTestHelper.createDuplicateMainGroup(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void test_stockMainGroup_create_success() throws Exception {
        StockMainGroupTestHelper.createMainGroup(mockMvc, objectMapper, authHeader());
    }

}
