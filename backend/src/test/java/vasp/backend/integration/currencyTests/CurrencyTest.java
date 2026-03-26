package vasp.backend.integration.currencyTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class CurrencyTest extends BaseIntegrationTest {

    @Test
    void testCreateCurrency_ShouldCreateSuccessfully() throws Exception {
        CurrencyTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListCurrencies_ShouldReturnList() throws Exception {
        CurrencyTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testUpdateCurrency_NameOnly_ShouldUpdateSuccessfully() throws Exception {
        CurrencyTestHelper.updateNameOnly(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testUpdateCurrency_SymbolAndRate_ShouldUpdateSuccessfully() throws Exception {
        CurrencyTestHelper.updateSymbolAndRate(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCurrency_WithInvalidCodeLength_ShouldFail() throws Exception {
        CurrencyTestHelper.createWithInvalidCodeLength(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCurrency_WithEmptyName_ShouldFail() throws Exception {
        CurrencyTestHelper.createWithEmptyName(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateCurrency_WithNullExchangeRate_ShouldFail() throws Exception {
        CurrencyTestHelper.createWithNullExchangeRate(mockMvc, objectMapper, authHeader());
    }
}