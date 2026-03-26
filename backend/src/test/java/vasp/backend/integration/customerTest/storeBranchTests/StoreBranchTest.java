package vasp.backend.integration.customerTest.storeBranchTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class StoreBranchTest extends BaseIntegrationTest {

    @Test
    void testCreateStoreBranch_ShouldCreateSuccessfully() throws Exception {
        StoreBranchTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListStoreBranches_ShouldReturnList() throws Exception {
        StoreBranchTestHelper.getFirst(mockMvc, objectMapper, authHeader());
    }

    // Negative cases
    @Test
    void testCreateStoreBranch_WithNullCode_ShouldFail() throws Exception {
        StoreBranchTestHelper.createWithNullCode(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateStoreBranch_WithEmptyName_ShouldFail() throws Exception {
        StoreBranchTestHelper.createWithEmptyName(mockMvc, objectMapper, authHeader());
    }
}