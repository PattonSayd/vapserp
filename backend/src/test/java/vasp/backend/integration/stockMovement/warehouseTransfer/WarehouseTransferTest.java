package vasp.backend.integration.stockMovement.warehouseTransfer;

import org.junit.jupiter.api.Test;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.integration.BaseIntegrationTest;
import vasp.backend.integration.common.ColorAndQuantityDto;
import vasp.backend.integration.common.SizeAndQuantityDto;
import vasp.backend.integration.stock.StockTestHelper;
import vasp.backend.integration.stockMovement.baseMovementTests.MovementSummaryTestHelper;
import vasp.backend.integration.stockMovement.warehouseEntry.WarehouseEntryHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

public class WarehouseTransferTest extends BaseIntegrationTest {


    private static final String COLOR_BLACK = "BLACK";
    private static final String COLOR_WHITE = "WHITE";

    private static final String SIZE_XL = "XL";
    private static final String SIZE_XS = "XS";

    private static final BigDecimal QTY_10 = BigDecimal.valueOf(10.0);
    private static final BigDecimal QTY_1 = BigDecimal.valueOf(1.0);
    private static final BigDecimal QTY_5 = BigDecimal.valueOf(5.0);
    private static final BigDecimal QTY_0 = BigDecimal.valueOf(0.0);

    private static final String SERIAL_1 = "SN-001";
    private static final String SERIAL_2 = "SN-002";


    /*---------------------Test with color--------------------*/

    /**
     * Test creating a warehouse transfer with size tracking and colors,
     * then checking the color quantities in both source and destination warehouses.
     */
    @Test
    public void test_warehouseTransfer_createAndCheck_with_colors() throws Exception {
        //prepare colors
        var colorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, QTY_10),
                new ColorAndQuantityDto(COLOR_WHITE, QTY_10));

        //extract color names
        List<String> colorNames = colorList.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse1 = WarehouseTestHelper.createAndReturnByName("WH1", mockMvc, objectMapper, authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseEntryHelper.createWithColorTracking(warehouse1, colorList, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");

        //get another warehouse
        WarehouseDto warehouse2 = WarehouseTestHelper.createAndReturnByName("WH2", mockMvc, objectMapper, authHeader());

        /* Create warehouse transfer with colors   */
        var transferColorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, QTY_5),
                new ColorAndQuantityDto(COLOR_WHITE, QTY_5));
        //Transfer document
        DocumentResponseDto transferDocResponse = WarehouseTransferTestHelper.createWithColorTracking(warehouse1,
                warehouse2,
                transferColorList,
                stockDto,
                mockMvc,
                objectMapper,
                authHeader());
        /*--Assertions--*/
        assertNotNull(transferDocResponse, "transferDocResponse should not be null");
        assertNotNull(transferDocResponse.id(), "transferDocResponse id not be null");

        //check color quantities in source warehouse after transfer
        //should be 5 less than initial 10
        BigDecimal blackCount1 = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, warehouse1.id(), mockMvc, objectMapper, authHeader());
        BigDecimal whiteCount1 = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_WHITE, warehouse1.id(), mockMvc, objectMapper, authHeader());

        /*-- Expected 5 --*/
        assertEquals(QTY_5, blackCount1, "BLACK quantity  should be 5");
        assertEquals(QTY_5, whiteCount1, "WHITE quantity  should be 5");
        //check color quantities after warehouse entry
        // expected 5
        BigDecimal blackCount = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), "BLACK", warehouse2.id(), mockMvc, objectMapper, authHeader());
        BigDecimal whiteCount = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), "WHITE", warehouse2.id(), mockMvc, objectMapper, authHeader());

        /*-- Expected 5 --*/

        assertEquals(QTY_5, blackCount, "BLACK quantity  should be 5");
        assertEquals(QTY_5, whiteCount, "WHITE quantity  should be 5");

    }


    /*---------------------Test with size--------------------*/

    @Test
    public void test_warehouseTransfer_createAndCheck_with_sizes() throws Exception {
        //prepare colors
        var sizes = List.of(
                new SizeAndQuantityDto(SIZE_XL, QTY_10),
                new SizeAndQuantityDto(SIZE_XS, QTY_10));


        //extract color names
        List<String> sizeNames = sizes.stream()
                .map(SizeAndQuantityDto::sizeName)
                .toList();

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSizeTracking(sizeNames, mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse1 = WarehouseTestHelper.createAndReturnByName("WH1", mockMvc, objectMapper, authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseEntryHelper.createWithSizeTracking(warehouse1, sizes, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");
        //check color quantities in source warehouse after transfer
        //should be 10
        BigDecimal xlQuantity = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse1.id(), mockMvc, objectMapper, authHeader());
        BigDecimal xsQuantity = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XS, warehouse1.id(), mockMvc, objectMapper, authHeader());

        /*-- Expected 10 --*/
        assertEquals(QTY_10, xlQuantity, "XL quantity should be 10");
        assertEquals(QTY_10, xsQuantity, "XS quantity should be 10");

        //get another warehouse
        WarehouseDto warehouse2 = WarehouseTestHelper.createAndReturnByName("WH2", mockMvc, objectMapper, authHeader());
        /* Create warehouse transfer with colors   */
        var transferSizeList = List.of(
                new SizeAndQuantityDto(SIZE_XL, QTY_5),
                new SizeAndQuantityDto(SIZE_XS, QTY_5));
        //Transfer document
        DocumentResponseDto transferDocResponse = WarehouseTransferTestHelper.createWithSizeTracking(warehouse1,
                warehouse2,
                transferSizeList,
                stockDto,
                mockMvc,
                objectMapper,
                authHeader());

        /*--Assertions--*/
        assertNotNull(transferDocResponse, "transferDocResponse should not be null");
        assertNotNull(transferDocResponse.id(), "transferDocResponse id not be null");

        //check color quantities after warehouse entry
        // expected 5
        BigDecimal xlQuantity1 = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse2.id(), mockMvc, objectMapper, authHeader());
        BigDecimal xsQuantity1 = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XS, warehouse2.id(), mockMvc, objectMapper, authHeader());

        /*-- Expected 5 --*/
        assertEquals(BigDecimal.valueOf(5.0), xlQuantity1, "XL quantity should be 5");
        assertEquals(BigDecimal.valueOf(5.0), xsQuantity1, "XS quantity should be 5");

        //Check WH1 quantities after transfer
        //should be 5
        BigDecimal xlQuantityAfterTransfer = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse1.id(), mockMvc, objectMapper, authHeader());
        BigDecimal xsQuantityAfterTransfer = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XS, warehouse1.id(), mockMvc, objectMapper, authHeader());
        /*-- Expected 5 --*/
        assertEquals(QTY_5, xlQuantityAfterTransfer, "XL quantity AfterTransfer should be 5");
        assertEquals(QTY_5, xsQuantityAfterTransfer, "XS quantity AfterTransfer should be 5");

        ///STEP::3

        /* Create warehouse transfer with colors   */
        var transferSizeList2 = List.of(
                new SizeAndQuantityDto(SIZE_XL, QTY_5),
                new SizeAndQuantityDto(SIZE_XS, QTY_5));
        //Transfer document
        DocumentResponseDto transferDocResponse2 = WarehouseTransferTestHelper.createWithSizeTracking(warehouse1,
                warehouse2,
                transferSizeList2,
                stockDto,
                mockMvc,
                objectMapper,
                authHeader());

        /*--Assertions--*/
        assertNotNull(transferDocResponse2, "transferDocResponse should not be null");
        assertNotNull(transferDocResponse2.id(), "transferDocResponse id not be null");

        //check color quantities after warehouse entry
        // expected 5
        BigDecimal xlQuantity2 = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse1.id(), mockMvc, objectMapper, authHeader());
        BigDecimal xsQuantity2 = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XS, warehouse1.id(), mockMvc, objectMapper, authHeader());

        /*-- Expected 5 --*/
        assertEquals(QTY_0, xlQuantity2, "XL quantity  should be 0");
        assertEquals(QTY_0, xsQuantity2, "XS quantity should be 0");

    }



    /*---------------------Test with serial Number--------------------*/

    @Test
    public void test_WarehouseTransfer_createAndCheck_with_serial_numbers() throws Exception {
        //prepare colors
        var initialSerialNumbers = List.of(SERIAL_1, SERIAL_2);
        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSerialNumberTracking(mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse1 = WarehouseTestHelper.createAndReturnByName("WH1", mockMvc, objectMapper, authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseEntryHelper.createWithSerialNumberTracking(warehouse1, initialSerialNumbers, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");
        //check color quantities in source warehouse after transfer
        //should be 10
        BigDecimal SERIAL_1_QUANTITY = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse1.id(), mockMvc, objectMapper, authHeader());
        BigDecimal SERIAL_2_QUANTITY = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse1.id(), mockMvc, objectMapper, authHeader());

        /*-- Expected 10 --*/
        assertEquals(QTY_1, SERIAL_1_QUANTITY, "SERIAL_1 quantity should be 1");
        assertEquals(QTY_1, SERIAL_2_QUANTITY, "SERIAL_2 quantity should be 1");

        /// TRANSFER STEP
        WarehouseDto warehouse2 = WarehouseTestHelper.createAndReturnByName("WH2", mockMvc, objectMapper, authHeader());
        /* Create warehouse transfer with colors   */

        //Transfer document
//        DocumentResponseDto transferDocResponse =  WarehouseTransferTestHelper.createWithSerialNumberTracking(warehouse1,
//                warehouse2,
//                initialSerialNumbers,
//                stockDto,
//                mockMvc,
//                objectMapper,
//                authHeader());

        /*--Assertions--*/
//        assertNotNull(transferDocResponse, "transferDocResponse should not be null");
//        assertNotNull(transferDocResponse.id(), "transferDocResponse id not be null");

        //check color quantities after warehouse entry
        // expected 5
//        BigDecimal xlQuantity1 =  MovementTestHelper.checkSerialNumberQuantity(stockDto.id(),SIZE_XL,warehouse2.id(),mockMvc,objectMapper,authHeader());
//        BigDecimal xsQuantity1 =  MovementTestHelper.checkSerialNumberQuantity(stockDto.id(),SIZE_XS,warehouse2.id(),mockMvc,objectMapper,authHeader());
//
//        /*-- Expected 5 --*/
//        assertEquals(BigDecimal.valueOf(5.0), xlQuantity1, "XL quantity should be 5");
//        assertEquals(BigDecimal.valueOf(5.0), xsQuantity1, "XS quantity should be 5");
//
//        //Check WH1 quantities after transfer
//        //should be 5
//        BigDecimal xlQuantityAfterTransfer =  MovementTestHelper.checkSizeQuantity(stockDto.id(),SIZE_XL,warehouse1.id(),mockMvc,objectMapper,authHeader());
//        BigDecimal xsQuantityAfterTransfer =  MovementTestHelper.checkSizeQuantity(stockDto.id(),SIZE_XS,warehouse1.id(),mockMvc,objectMapper,authHeader());
//        /*-- Expected 5 --*/
//        assertEquals(QTY_5, xlQuantityAfterTransfer, "XL quantity AfterTransfer should be 5");
//        assertEquals(QTY_5, xsQuantityAfterTransfer, "XS quantity AfterTransfer should be 5");


    }

}
