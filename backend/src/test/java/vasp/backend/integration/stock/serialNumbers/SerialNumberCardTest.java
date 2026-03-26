package vasp.backend.integration.stock.serialNumbers;

import org.apache.commons.lang3.StringUtils;
import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

import java.util.Random;

public class SerialNumberCardTest extends BaseIntegrationTest {

    @Test
    public void testCreateMethod() throws Exception {
        Random random = new Random();
        String randomNumber = "SN" +  random.nextInt(400) + 1;
        //check create method
        SerialNumberCardTestHelper.create(randomNumber,mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testCreateDublicate() throws Exception {
        SerialNumberCardTestHelper.checkDublicate(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testWithEmptyStock() throws Exception {
        SerialNumberCardTestHelper.checkWithNullStock(mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testCheckNullSerialNumber() throws Exception {
        SerialNumberCardTestHelper.checkNullOrEmptySerialNumber(null,mockMvc, objectMapper, authHeader())
                ;
    }

    @Test
    public void testCheckEmptySerialNumber() throws Exception {
        SerialNumberCardTestHelper.checkNullOrEmptySerialNumber(StringUtils.EMPTY,mockMvc, objectMapper, authHeader());
    }

}
