package vasp.backend.integration.taxTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

/**
 * Integration tests for Tax module.
 */
public class TaxTest extends BaseIntegrationTest {

    @Test
    void testCreateTax_ShouldCreateSuccessfully() throws Exception {
        TaxTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListTaxes_ShouldReturnList() throws Exception {
        TaxTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }
}