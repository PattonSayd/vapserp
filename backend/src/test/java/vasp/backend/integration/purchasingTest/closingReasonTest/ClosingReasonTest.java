package vasp.backend.integration.purchasingTest.closingReasonTest;

import org.apache.commons.lang3.StringUtils;
import org.junit.jupiter.api.Test;
import vasp.backend.integration.BaseIntegrationTest;

public class ClosingReasonTest  extends BaseIntegrationTest {

    @Test
    public void testCheckEmptySerialNumber() throws Exception {
        ClosingReasonTestHelper.create(StringUtils.EMPTY,mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testCheck_create_duplicate_Should_ReturnException() throws Exception {
        ClosingReasonTestHelper.checkDuplicate(mockMvc, objectMapper, authHeader());
    }
}

