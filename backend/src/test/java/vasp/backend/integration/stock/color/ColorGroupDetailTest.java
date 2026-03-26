package vasp.backend.integration.stock.color;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class ColorGroupDetailTest extends BaseIntegrationTest {

    @Test
    public void createColorGroupDetail_shouldCreateSuccessfully() throws Exception {
        ColorGroupDetailTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createColorGroupDetail_shouldReturnParentColorGroup() throws Exception {
        ColorGroupDetailTestHelper.createColorGroupDetailAndReturnColorGroup(
                mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createColorGroupDetail_shouldFailWhenColorIsDuplicate() throws Exception {
        ColorGroupDetailTestHelper.createColorGroupWithDuplicateColor(
                mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomColorGroupDetail_shouldReturnValidDetail() throws Exception {
        ColorGroupDetailTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
