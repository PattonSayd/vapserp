package vasp.backend.integration.stockMovement.warehouseShipping;

import org.junit.jupiter.api.Test;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.integration.BaseIntegrationTest;
import vasp.backend.integration.common.ColorAndQuantityDto;
import vasp.backend.integration.common.SizeAndQuantityDto;
import vasp.backend.integration.stock.StockTestHelper;
import vasp.backend.integration.stock.serialNumbers.SerialNumberCardTestHelper;
import vasp.backend.integration.stockMovement.baseMovementTests.MovementSummaryTestHelper;
import vasp.backend.integration.stockMovement.warehouseEntry.WarehouseEntryHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class WarehouseShippingTest extends BaseIntegrationTest {


    private static final String COLOR_BLACK = "BLACK";

    private static final String SIZE_XL = "XL";

    private static final BigDecimal QTY_10 = BigDecimal.valueOf(10.0);

    private static final String SERIAL_1 = "SN-001";
    private static final String SERIAL_2 = "SN-002";


    /*---------------------Test with color--------------------*/

    /**
     * Test creating a warehouse shipping with size tracking and colors,
     * then checking the color quantities in both source and destination warehouses.
     */
    @Test
    public void test_warehouseShipping_createAndCheck_with_colors() throws Exception {
        //prepare colors
        var colorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, QTY_10)
        );

        //extract color names
        List<String> colorNames = colorList.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());

        //get warehouse
        WarehouseDto warehouse1 = WarehouseTestHelper.createAndReturnByName("WH1", mockMvc, objectMapper, authHeader());

        //shipping warehouse
        WarehouseDto shippingWarehouse = WarehouseTestHelper.createAndReturnByName("SHIPPING_WH", mockMvc, objectMapper, authHeader());

        //get another warehouse
        WarehouseDto warehouse2 = WarehouseTestHelper.createAndReturnByName("WH2", mockMvc, objectMapper, authHeader());

        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseEntryHelper.createWithColorTracking(warehouse1, colorList, stockDto, mockMvc, objectMapper, authHeader());

        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");

        //Check WH1 quantities before shipping
        BigDecimal blackCount = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, warehouse1.id(), mockMvc, objectMapper, authHeader());
        assertEquals(QTY_10, blackCount, "BLACK quantity WH1 BeforeShipping should be 10 but found " + blackCount);


        //Create warehouse shipping with colors
        var shippingColorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, QTY_10)
                //,
                //new ColorAndQuantityDto(COLOR_WHITE, QTY_10)
        );

        //Shipping document
        DocumentResponseDto shippingDocResponse = WarehouseShippingTestHelper.createWithColorTracking(
                warehouse1,
                warehouse2,
                shippingWarehouse,
                shippingColorList,
                stockDto,
                mockMvc,
                objectMapper,
                authHeader());
        //assertions
        assertNotNull(shippingDocResponse, "shippingDocResponse should not be null");
        assertNotNull(shippingDocResponse.id(), "shippingDocResponse id not be null");


        //Check WH1 quantities after shipping
        BigDecimal blackCountAfterTransfer = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, warehouse1.id(), mockMvc, objectMapper, authHeader());
        assertEquals(0, blackCountAfterTransfer.compareTo(BigDecimal.ZERO), "BLACK quantity WH1 AfterShipping should be 0 but found " + blackCountAfterTransfer);

        //Check Shipping WH quantities after shipping
        BigDecimal blackCountInShippingWH = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        assertEquals(QTY_10, blackCountInShippingWH, "BLACK quantity in Shipping WH should be 10 but found " + blackCountInShippingWH);
        //complete shipping
        WarehouseShippingTestHelper.completeShippingDocument(shippingDocResponse.id(), mockMvc, authHeader());

        //Check Shipping WH quantities after shipping completion
        BigDecimal blackCountAfterShippingCompletion = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        assertEquals(BigDecimal.ZERO, blackCountAfterShippingCompletion, "BLACK quantity in After Shipping Completed shippingWarehouse should be 0 but found " + blackCountAfterShippingCompletion);

        //Check WH2 quantities after shipping completion
        BigDecimal blackCountShippingCompletion = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, warehouse2.id(), mockMvc, objectMapper, authHeader());
        assertEquals(QTY_10, blackCountShippingCompletion, "BLACK quantity in WH2 should be 10 but found " + blackCountShippingCompletion);
    }

    @Test
    public void test_warehouseShipping_createAndCheck_with_sizes() throws Exception {
        //prepare colors
        var sizeList = List.of(
                new SizeAndQuantityDto(SIZE_XL, QTY_10)
        );

        //extract color names
        List<String> sizeNames = sizeList.stream()
                .map(SizeAndQuantityDto::sizeName)
                .toList();

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSizeTracking(sizeNames, mockMvc, objectMapper, authHeader());

        //get warehouse
        WarehouseDto warehouse1 = WarehouseTestHelper.createAndReturnByName("WH1", mockMvc, objectMapper, authHeader());

        //shipping warehouse
        WarehouseDto shippingWarehouse = WarehouseTestHelper.createAndReturnByName("SHIPPING_WH", mockMvc, objectMapper, authHeader());

        //get another warehouse
        WarehouseDto warehouse2 = WarehouseTestHelper.createAndReturnByName("WH2", mockMvc, objectMapper, authHeader());

        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseEntryHelper.createWithSizeTracking(warehouse1, sizeList, stockDto, mockMvc, objectMapper, authHeader());

        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");

        //Check WH1 quantities before shipping
        BigDecimal blackCount = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse1.id(), mockMvc, objectMapper, authHeader());
        assertEquals(QTY_10, blackCount, "SIZE_XL quantity WH1 BeforeShipping should be 10 but found " + blackCount);


        //Create warehouse shipping with colors
        var shippingSizeList = List.of(
                new SizeAndQuantityDto(SIZE_XL, QTY_10)
        );

        //Shipping document
        DocumentResponseDto shippingDocResponse = WarehouseShippingTestHelper.createWithSizeTracking(
                warehouse1,
                warehouse2,
                shippingWarehouse,
                shippingSizeList,
                stockDto,
                mockMvc,
                objectMapper,
                authHeader());
        //assertions
        assertNotNull(shippingDocResponse, "shippingDocResponse should not be null");
        assertNotNull(shippingDocResponse.id(), "shippingDocResponse id not be null");


        //Check WH1 quantities after shipping
        BigDecimal blackCountAfterTransfer = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse1.id(), mockMvc, objectMapper, authHeader());
        assertEquals(0, blackCountAfterTransfer.compareTo(BigDecimal.ZERO), "SIZE_XL quantity WH1 AfterShipping should be 0 but found " + blackCountAfterTransfer);

        //Check Shipping WH quantities after shipping
        BigDecimal blackCountInShippingWH = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        assertEquals(QTY_10, blackCountInShippingWH, "SIZE_XL quantity in Shipping WH should be 10 but found " + blackCountInShippingWH);

        //complete shipping
        WarehouseShippingTestHelper.completeShippingDocument(shippingDocResponse.id(), mockMvc, authHeader());

        //Check Shipping WH quantities after shipping completion
        BigDecimal blackCountAfterShippingCompletion = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        assertEquals(BigDecimal.ZERO, blackCountAfterShippingCompletion, "SIZE_XL quantity in After Shipping Completed shippingWarehouse should be 0 but found " + blackCountAfterShippingCompletion);

        //Check WH2 quantities after shipping completion
        BigDecimal blackCountShippingCompletion = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse2.id(), mockMvc, objectMapper, authHeader());
        assertEquals(QTY_10, blackCountShippingCompletion, "SIZE_XL quantity in WH2 should be 10 but found " + blackCountShippingCompletion);
    }

    /*---------------------Test with serial Number--------------------*/
    @Test
    public void test_WarehouseShipping_createAndCheck_with_serial_numbers() throws Exception {
        //prepare colors
        var initialSerialNumbers = List.of(SERIAL_1, SERIAL_2);

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSerialNumberTracking(mockMvc, objectMapper, authHeader());

        //get warehouse
        WarehouseDto warehouse1 = WarehouseTestHelper.createAndReturnByName("WH1", mockMvc, objectMapper, authHeader());

        //shipping warehouse
        WarehouseDto shippingWarehouse = WarehouseTestHelper.createAndReturnByName("SHIPPING_WH", mockMvc, objectMapper, authHeader());

        //get another warehouse
        WarehouseDto warehouse2 = WarehouseTestHelper.createAndReturnByName("WH2", mockMvc, objectMapper, authHeader());

        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseEntryHelper.createWithSerialNumberTracking(warehouse1, initialSerialNumbers, stockDto, mockMvc, objectMapper, authHeader());

        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");

        //Check WH1 quantities before shipping
        BigDecimal serial1Count = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse1.id(), mockMvc, objectMapper, authHeader());
        BigDecimal serial2Count = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse1.id(), mockMvc, objectMapper, authHeader());
        assertEquals(0, serial1Count.compareTo(BigDecimal.ONE), "SERIAL_1 quantity WH1 BeforeShipping should be 1 but found " + serial1Count);
        assertEquals(0, serial2Count.compareTo(BigDecimal.ONE), "SERIAL_2 quantity WH1 BeforeShipping should be 1 but found " + serial2Count);


        List<UUID> serialNumberIds = new ArrayList<>();
        for (String serial : initialSerialNumbers) {
            UUID serialId = SerialNumberCardTestHelper.getBySerialName(serial, stockDto.id(), mockMvc, objectMapper, authHeader()).id();
            serialNumberIds.add(serialId);
        }
        //Shipping document
        DocumentResponseDto shippingDocResponse = WarehouseShippingTestHelper.createWithSerialNumberTracking(
                warehouse1,
                warehouse2,
                shippingWarehouse,
                serialNumberIds,
                stockDto,
                mockMvc,
                objectMapper,
                authHeader());
        //assertions
        assertNotNull(shippingDocResponse, "shippingDocResponse should not be null");
        assertNotNull(shippingDocResponse.id(), "shippingDocResponse id not be null");


        //Check WH1 quantities after shipping
        BigDecimal serial1CountAfterTransfer = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse1.id(), mockMvc, objectMapper, authHeader());
        BigDecimal serial2CountAfterTransfer = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse1.id(), mockMvc, objectMapper, authHeader());
        assertEquals(0, serial1CountAfterTransfer.compareTo(BigDecimal.ZERO),
                "SERIAL_1 quantity WH1 AfterShipping should be 0 but found " + serial1CountAfterTransfer);

        assertEquals(0, serial2CountAfterTransfer.compareTo(BigDecimal.ZERO),
                "SERIAL_2 quantity WH1 AfterShipping should be 0 but found " + serial2CountAfterTransfer);

        //Check Shipping WH quantities after shipping
        BigDecimal serial1CountInShippingWH = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal serial2CountInShippingWH = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        assertEquals(0, serial1CountInShippingWH.compareTo(BigDecimal.ONE), "SERIAL_1 quantity in Shipping WH should be 1 but found " + serial1CountInShippingWH);
        assertEquals(0, serial2CountInShippingWH.compareTo(BigDecimal.ONE), "SERIAL_2 quantity in Shipping WH should be 1 but found " + serial2CountInShippingWH);

        //complete shipping
        WarehouseShippingTestHelper.completeShippingDocument(shippingDocResponse.id(), mockMvc, authHeader());

        //Check Shipping WH quantities after shipping completion
        BigDecimal serial1CountAfterShippingCompletion = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal serial2CountAfterShippingCompletion = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, shippingWarehouse.id(), mockMvc, objectMapper, authHeader());
        assertEquals(0, serial1CountAfterShippingCompletion.compareTo(BigDecimal.ZERO), "SERIAL_1 quantity in After Shipping Completed shippingWarehouse should be 0 but found " + serial1CountAfterShippingCompletion);
        assertEquals(0, serial2CountAfterShippingCompletion.compareTo(BigDecimal.ZERO), "SERIAL_2 quantity in After Shipping Completed shippingWarehouse should be 0 but found " + serial2CountAfterShippingCompletion);

        //Check WH2 quantities after shipping completion
        BigDecimal serial1CountShippingCompletion = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse2.id(), mockMvc, objectMapper, authHeader());
        BigDecimal serial2CountShippingCompletion = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse2.id(), mockMvc, objectMapper, authHeader());
        assertEquals(0, serial1CountShippingCompletion.compareTo(BigDecimal.ONE), "SERIAL_1 quantity in WH2 should be 1 but found " + serial1CountShippingCompletion);
        assertEquals(0, serial2CountShippingCompletion.compareTo(BigDecimal.ONE), "SERIAL_2 quantity in WH2 should be 1 but found " + serial2CountShippingCompletion);


    }

}
