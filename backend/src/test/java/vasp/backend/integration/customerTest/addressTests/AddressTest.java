package vasp.backend.integration.customerTest.addressTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class AddressTest extends BaseIntegrationTest {

    @Test
    void testCreateAddress_ShouldCreateSuccessfully() throws Exception {
        AddressTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListAddresses_ShouldReturnList() throws Exception {
        AddressTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    // Negative cases
    @Test
    void testCreateAddress_WithNullCustomer_ShouldFail() throws Exception {
        AddressTestHelper.createWithNullCustomer(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateAddress_WithEmptyAddress_ShouldFail() throws Exception {
        AddressTestHelper.createWithEmptyAddress(mockMvc, objectMapper, authHeader());
    }
}