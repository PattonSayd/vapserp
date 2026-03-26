package vasp.backend.integration.priceTypeTests;


import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class PriceTypeExpressionTest extends BaseIntegrationTest {

    @Test
    void testCreatePriceTypeExpression_ShouldCreateSuccessfully() throws Exception {
        PriceTypeExpressionTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListPriceTypeExpressions_ShouldReturnList() throws Exception {
        PriceTypeExpressionTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    // Negative
    @Test
    void testCreatePriceTypeExpression_WithNullCtPriceType_ShouldFail() throws Exception {
        PriceTypeExpressionTestHelper.createWithNullCtPriceType(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreatePriceTypeExpression_WithDuplicateOperator_ShouldFail() throws Exception {
        PriceTypeExpressionTestHelper.createDuplicateShouldFail(mockMvc, objectMapper, authHeader());
    }
}