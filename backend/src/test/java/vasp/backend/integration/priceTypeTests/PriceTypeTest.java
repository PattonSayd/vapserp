package vasp.backend.integration.priceTypeTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class PriceTypeTest extends BaseIntegrationTest {

    @Test
    void testCreatePriceType_Base_ShouldCreateSuccessfully() throws Exception {
        PriceTypeTestHelper.createBase(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreatePriceType_WithExpression_ShouldCreateSuccessfully() throws Exception {
        PriceTypeTestHelper.createWithExpression(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListPriceTypes_ShouldReturnList() throws Exception {
        PriceTypeTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testPriceType_IsExpired_ShouldReturnCorrectValue() throws Exception {
        var pt = PriceTypeTestHelper.createWithExpression(mockMvc, objectMapper, authHeader());
        PriceTypeTestHelper.isExpired(mockMvc, objectMapper, authHeader(), pt.id());
    }

    // Negative
    @Test
    void testCreatePriceType_WithEmptyName_ShouldFail() throws Exception {
        PriceTypeTestHelper.createWithEmptyName(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreatePriceType_WithInvalidExpression_ShouldFail() throws Exception {
        PriceTypeTestHelper.createWithInvalidExpression(mockMvc, objectMapper, authHeader());
    }
}