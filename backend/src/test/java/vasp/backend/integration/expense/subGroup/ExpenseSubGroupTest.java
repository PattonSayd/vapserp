package vasp.backend.integration.expense.subGroup;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;


public class ExpenseSubGroupTest extends BaseIntegrationTest {

    @Test
    public void testCreateExpenseSubGroup_ShouldCreateSuccessfully() throws Exception {
        ExpenseSubGroupTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testCreateExpenseSubGroup_WithNullMainGroup_ShouldFail() throws Exception {
        ExpenseSubGroupTestHelper.testNullMainGroup(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testListExpenseSubGroups_ShouldReturnRandomFirst() throws Exception {
        ExpenseSubGroupTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());
    }
}
