package vasp.backend.integration.areaTests;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class AreaTest extends BaseIntegrationTest {

    @Test
    void testCreateArea_ShouldCreateSuccessfully() throws Exception {
        AreaTestHelper.createArea(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testListAreas_ShouldReturnList() throws Exception {
        AreaTestHelper.createArea(mockMvc, objectMapper, authHeader());
        AreaTestHelper.getFirstArea(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateArea_WithEmptyName_ShouldFail() throws Exception {
        AreaTestHelper.createAreaWithEmptyName(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateArea_WithEmptyCode_ShouldFail() throws Exception {
        AreaTestHelper.createAreaWithEmptyCode(mockMvc, objectMapper, authHeader());
    }

    @Test
    void testCreateArea_WithNullAreaType_ShouldFail() throws Exception {
        AreaTestHelper.createAreaWithNullAreaType(mockMvc, objectMapper, authHeader());
    }

    // Optional: parent-child hierarchy test
    @Test
    void testCreateArea_WithParent_ShouldCreateSuccessfully() throws Exception {
        AreaTestHelper.createAreaWithParent(mockMvc, objectMapper, authHeader());
    }
}