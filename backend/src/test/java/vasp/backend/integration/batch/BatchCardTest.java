package vasp.backend.integration.batch;

import org.apache.commons.lang3.StringUtils;
import org.junit.jupiter.api.Test;
import vasp.backend.dto.stock.batch.BatchCreateDto;
import vasp.backend.integration.BaseIntegrationTest;
import vasp.backend.integration.stock.StockTestHelper;

import java.util.Random;

public class BatchCardTest extends BaseIntegrationTest {

    @Test
    public void testCreateMethod() throws Exception {


//
//        BatchCreateDto.builder().code("BATCH-001").productId().build();
//        //check create method
//        BatchCardTestHelper.create(randomNumber,mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testCreateDublicate() throws Exception {
//        BatchCardTestHelper.checkDublicate(mockMvc, objectMapper, authHeader());
    }


}
