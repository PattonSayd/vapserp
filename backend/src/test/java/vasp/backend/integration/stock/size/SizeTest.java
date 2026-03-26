package vasp.backend.integration.stock.size;

import org.junit.jupiter.api.Test;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.integration.BaseIntegrationTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class SizeTest extends BaseIntegrationTest {

    @Test
    public void createSize_shouldCreateSuccessfully() throws Exception {
        SizeTestHelper.create(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createSize_shouldFailWhenNameIsDuplicate() throws Exception {
        SizeTestHelper.createDuplicate(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void getRandomSize_shouldReturnValidSize() throws Exception {
        SizeTestHelper.getRandomData(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void createSizesByList_shouldCreateAllProvidedSizes() throws Exception {
        // list of sizes
        var listOfSizes = List.of("XL", "L", "M", "S", "XS", "XXL", "XXXL");

        // create sizes from list
        List<SizeDto> sizeDtos = SizeTestHelper.createSizesByList(
                listOfSizes, mockMvc, objectMapper, authHeader()
        );

        assertEquals(
                listOfSizes.size(),
                sizeDtos.size(),
                "Size list size should be equal to created SizeDto list size"
        );
    }
}
