package vasp.backend.integration.stock.size;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class SizeGroupTest extends BaseIntegrationTest {

    @Test
    public void createSizeGroup_shouldCreateSuccessfully() throws Exception {
        SizeGroupTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomSizeGroup_shouldReturnValidSizeGroup() throws Exception {
        SizeGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createSizeGroup_shouldFailWhenNameIsEmpty() throws Exception {
        SizeGroupTestHelper.validateWithEmptyName(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createSizeGroup_shouldFailWhenNameIsDuplicate() throws Exception {
        SizeGroupTestHelper.createDuplicate(mockMvc, objectMapper, authHeader());
    }
}
