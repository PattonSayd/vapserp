package vasp.backend.integration.customerTest;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class CustomerTest extends BaseIntegrationTest {

    @Test
    void testCreateCustomer_ShouldCreateSuccessfully() throws Exception {
        CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCustomer_WithNullCurrency_ShouldFail() throws Exception {
        CustomerTestHelper.createWithNullCurrency(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListCustomers_ShouldReturnList() throws Exception {
        CustomerTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    // Negative cases
    @Test
    void testCreateCustomer_WithEmptyCode_ShouldFail() throws Exception {
        CustomerTestHelper.createWithEmptyCode(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCustomer_WithEmptyName_ShouldFail() throws Exception {
        CustomerTestHelper.createWithEmptyName(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCustomer_WithNullPartyType_ShouldFail() throws Exception {
        CustomerTestHelper.createWithNullPartyType(mockMvc, objectMapper, authHeader());
    }
}