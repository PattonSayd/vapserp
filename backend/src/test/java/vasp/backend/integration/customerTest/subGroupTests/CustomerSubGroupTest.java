package vasp.backend.integration.customerTest.subGroupTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

/**
 * Integration tests for /api/customer/sub-group endpoints.
 * Validates create, list, and basic validation error cases.
 */
public class CustomerSubGroupTest extends BaseIntegrationTest {

    @Test
    void testCreateCustomerSubGroup_ShouldCreateSuccessfully() throws Exception {
        CustomerSubGroupTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListCustomerSubGroups_ShouldReturnList() throws Exception {
        CustomerSubGroupTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCustomerSubGroup_WithNullMainGroup_ShouldFail() throws Exception {
        CustomerSubGroupTestHelper.createWithNullMainGroup(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCustomerSubGroup_WithEmptyName_ShouldFail() throws Exception {
        CustomerSubGroupTestHelper.createWithEmptyName(mockMvc, objectMapper, authHeader());
    }
}