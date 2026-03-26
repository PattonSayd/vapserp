package vasp.backend.integration.purchasingTest.purchaseRequestTest;

import org.apache.commons.lang3.StringUtils;
import org.junit.jupiter.api.Test;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.integration.BaseIntegrationTest;
import vasp.backend.integration.common.ColorAndQuantityDto;
import vasp.backend.integration.stock.StockTestHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.List;

public class PurchaseRequestTest extends BaseIntegrationTest {


    private static final String COLOR_BLACK = "BLACK";
    private static final String COLOR_WHITE = "WHITE";

    private static final String SIZE_XL = "XL";
    private static final String SIZE_XS = "XS";

    private static final BigDecimal QTY_10 = BigDecimal.valueOf(10.0);
    private static final BigDecimal QTY_1 = BigDecimal.valueOf(1.0);

    private static final String SERIAL_1 = "SN-001";
    private static final String SERIAL_2 = "SN-002";

    private static final String BTC_001 = "BTC-001";
    private static final String BTC_002 = "BTC-002";

    @Test
    public void testCheck_IsConfirmedTrue_ShouldReturnTrue() throws Exception {

        var colorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.valueOf(10)),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.valueOf(10)));

        //extract color names
        List<String> colorNames = colorList.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();
        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithColorTracking(colorNames,  mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.createAndReturnByName("WH2",mockMvc, objectMapper,authHeader());

        Boolean isConfirmed = false;

        DocumentResponseDto documentResponseDto = PurchaseRequestTestHelper.createWithIsConfirmedFalse(warehouse,COLOR_BLACK,stockDto,isConfirmed,mockMvc, objectMapper, authHeader());

        PurchaseRequestTestHelper.checkDocumentLines(documentResponseDto,mockMvc,objectMapper,authHeader());
    }

    @Test
    public void testCheck_IsConfirmedTrue_ShouldReturnFalse() throws Exception {

        var colorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.valueOf(10)),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.valueOf(10)));

        //extract color names
        List<String> colorNames = colorList.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();
        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithColorTracking(colorNames,  mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.createAndReturnByName("WH2",mockMvc, objectMapper,authHeader());

        Boolean isConfirmed = true;

        PurchaseRequestTestHelper.createWithIsConfirmedTueButApproverUserNull(warehouse,COLOR_BLACK,stockDto,isConfirmed,mockMvc, objectMapper, authHeader());
    }

}

