package vasp.backend.integration.stock.color;

import com.github.javafaker.Faker;
import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

import java.util.Locale;

public class ColorGroupTest extends BaseIntegrationTest {

    @Test
    public void createColorGroup_shouldCreateSuccessfully() throws Exception {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        var randomNumber = faker.number().numberBetween(1, 555);

        ColorGroupTestHelper.create(
                faker.color().name() + randomNumber,
                mockMvc,
                objectMapper,
                authHeader()
        );
    }

    @Test
    public void createColorGroup_shouldFailWhenNameIsDuplicate() throws Exception {
        ColorGroupTestHelper.createDuplicate(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomColorGroup_shouldReturnValidColorGroup() throws Exception {
        ColorGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createColorGroup_shouldFailWhenNameIsEmpty() throws Exception {
        ColorGroupTestHelper.validateWithEmptyName(mockMvc, objectMapper, authHeader());
    }
}
