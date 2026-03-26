package vasp.backend.integration.expense;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class ExpenseTest extends BaseIntegrationTest {

    @Test
    public void testCreateExpense_ShouldCreateSuccessfully() throws Exception {
        ExpenseTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testCreateExpense_WithNullUnit_ShouldFail() throws Exception {
        ExpenseTestHelper.createWithNullUnit(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testListExpenses_ShouldReturnList() throws Exception {
        ExpenseTestHelper.getList(mockMvc, objectMapper, authHeader());
    }
}
