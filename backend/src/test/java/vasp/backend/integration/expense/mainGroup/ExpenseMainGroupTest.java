package vasp.backend.integration.expense.mainGroup;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class ExpenseMainGroupTest extends BaseIntegrationTest {

    @Test
    public void testCreateExpenseMainGroup_ShouldCreateSuccessfully() throws Exception {
        ExpenseMainGroupTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testListExpenseMainGroups_ShouldReturnRandomFirst() throws Exception {
        ExpenseMainGroupTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());
    }
}
