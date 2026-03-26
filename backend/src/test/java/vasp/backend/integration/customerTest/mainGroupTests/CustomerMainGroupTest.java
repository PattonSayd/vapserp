package vasp.backend.integration.customerTest.mainGroupTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class CustomerMainGroupTest extends BaseIntegrationTest {

    @Test
    void testCreateCustomerMainGroup_ShouldCreateSuccessfully() throws Exception {
        CustomerMainGroupTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListCustomerMainGroups_ShouldReturnList() throws Exception {
        CustomerMainGroupTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCustomerMainGroup_WithEmptyName_ShouldFail() throws Exception {
        CustomerMainGroupTestHelper.createWithEmptyName(mockMvc, objectMapper, authHeader());
    }
}