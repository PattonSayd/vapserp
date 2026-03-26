package vasp.backend.integration.bankAccount;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

/**
 * Integration tests for Bank Account module.
 */
public class BankAccountIntegrationTest extends BaseIntegrationTest {

    @Test
    void testCreateBankAccount_ShouldCreateSuccessfully() throws Exception {
        BankAccountTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListBankAccounts_ShouldReturnList() throws Exception {
        BankAccountTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }
}