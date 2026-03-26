package vasp.backend.integration.employeeTest;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class EmployeeTest extends BaseIntegrationTest {

    @Test
    void testCreateEmployee_ShouldCreateSuccessfully() throws Exception {
        EmployeeTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListEmployees_ShouldReturnList() throws Exception {
        EmployeeTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    // Negative case
    @Test
    void testCreateEmployee_WithEmptyName_ShouldFail() throws Exception {
        EmployeeTestHelper.createWithEmptyName(mockMvc, objectMapper, authHeader());
    }
}