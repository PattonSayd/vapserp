package vasp.backend.integration.stock.color;

import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class ColorTest extends BaseIntegrationTest {

    @Test
    public void createColor_shouldCreateSuccessfully() throws Exception {
        ColorTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createColor_shouldFailWhenNameIsDuplicate() throws Exception {
        ColorTestHelper.createDuplicate(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomColor_shouldReturnValidColor() throws Exception {
        ColorTestHelper.getRandomColor(mockMvc, objectMapper, authHeader());
    }
}
