package vasp.backend.integration.stockMovement.warehouseCountExitTests;

import org.junit.jupiter.api.Test;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.batch.BatchReadDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.integration.BaseIntegrationTest;
import vasp.backend.integration.batch.BatchCardTestHelper;
import vasp.backend.integration.common.ColorAndQuantityDto;
import vasp.backend.integration.common.SizeAndQuantityDto;
import vasp.backend.integration.stock.StockTestHelper;
import vasp.backend.integration.stock.serialNumbers.SerialNumberCardTestHelper;
import vasp.backend.integration.stockMovement.baseMovementTests.MovementSummaryTestHelper;
import vasp.backend.integration.stockMovement.warehouseCountEntry.WarehouseCountEntryTestHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class WarehouseCountExitTest extends BaseIntegrationTest {
    private static final String COLOR_BLACK = "BLACK";
    private static final String COLOR_WHITE = "WHITE";

    private static final String SIZE_XL = "XL";
    private static final String SIZE_XS = "XS";

    private static final BigDecimal QTY_10 = BigDecimal.valueOf(10.0);

    private static final String SERIAL_1 = "SN-001";
    private static final String SERIAL_2 = "SN-002";

    private static final String BTC_001 = "BTC-001";

    /**
     * * Test creating a warehouse count exit with size tracking and colors.
     */
    @Test
    public void createWarehouseCountCountExitWithColors_shouldCreateDocumentSuccessfully() throws Exception {
        //prepare colors
        var colorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.valueOf(10)),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.valueOf(10)));

        //extract color names
        List<String> colorNames = colorList.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());

        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        //create warehouse count exit with size tracking
        DocumentResponseDto documentResponseDto = WarehouseCountExitTestHelper.createWithColorTracking(warehouse, colorList, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");
    }

    /**
     * Test creating a warehouse count exit with  colors,
     * then checking the color quantities in the warehouse.
     */
    @Test
    public void createWarehouseCountExitWithColors_shouldPersistColorQuantitiesInWarehouse() throws Exception {
        //prepare colors
        var colorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.valueOf(10)),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.valueOf(10)));
        //extract color names
        List<String> colorNames = colorList.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();
        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto entryDocumentResponseDto = WarehouseCountEntryTestHelper.createWithColorTracking(warehouse, colorList, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(entryDocumentResponseDto, "Entry DocumentResponseDto should not be null");
        assertNotNull(entryDocumentResponseDto.id(), "Entry  DocumentResponseDto id not be null");
        //check color quantities after warehouse entry
        BigDecimal entryBlackCount = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal entryWhiteCount = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader());

        assertEquals(0, entryBlackCount.compareTo(QTY_10), "Entry BLACK quantity should be 10");
        assertEquals(0, entryWhiteCount.compareTo(QTY_10), "Entry WHITE quantity should be 10");

        //create warehouse exit with size tracking
        DocumentResponseDto exitDocumentResponseDto = WarehouseCountExitTestHelper.createWithColorTracking(warehouse, colorList, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(exitDocumentResponseDto, "Exit DocumentResponseDto should not be null");
        assertNotNull(exitDocumentResponseDto.id(), "Exit  DocumentResponseDto id not be null");
        //check color quantities after warehouse exit
        BigDecimal exitBlackCount = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal exitWhiteCount = MovementSummaryTestHelper.checkColorQuantity(stockDto.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader());

        assertEquals(0, exitBlackCount.compareTo(BigDecimal.ZERO), "Exit BLACK quantity should be 0");
        assertEquals(0, exitWhiteCount.compareTo(BigDecimal.ZERO), "Exit WHITE quantity should be 0");
    }

    /*---------------------Test with size--------------------*/
    @Test
    public void createWarehouseCountExitWithSizes_shouldCreateDocumentSuccessfully() throws Exception {
        //prepare colors
        var sizes = List.of(
                new SizeAndQuantityDto(SIZE_XL, BigDecimal.valueOf(10)),
                new SizeAndQuantityDto(SIZE_XS, BigDecimal.valueOf(10)));

        //extract color names
        List<String> sizeNames = sizes.stream()
                .map(SizeAndQuantityDto::sizeName)
                .toList();
        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSizeTracking(sizeNames, mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        //create warehouse exit with size tracking
        DocumentResponseDto documentResponseDto = WarehouseCountExitTestHelper.createWithSizeTracking(warehouse, sizes, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");
    }

    /**
     * Test creating a warehouse count entry with  sizes,
     * then checking the size quantities in the warehouse.
     */
    @Test
    public void createWarehouseCountExitWithSizes_shouldPersistSizeQuantitiesInWarehouse() throws Exception {
        //prepare sizes
        var sizes = List.of(
                new SizeAndQuantityDto(SIZE_XL, BigDecimal.valueOf(10)),
                new SizeAndQuantityDto(SIZE_XS, BigDecimal.valueOf(10)));
        //extract color names
        List<String> sizesNames = sizes.stream()
                .map(SizeAndQuantityDto::sizeName)
                .toList();
        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSizeTracking(sizesNames, mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto entryDocumentResponseDto = WarehouseCountEntryTestHelper.createWithSizeTracking(warehouse, sizes, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(entryDocumentResponseDto, "EntryDocumentResponseDto should not be null");
        assertNotNull(entryDocumentResponseDto.id(), "EntryDocumentResponseDto id not be null");
        //check color quantities after warehouse entry
        BigDecimal entryXlCount = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal entryXsCount = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader());

        //assertions
        assertEquals(0, entryXlCount.compareTo(QTY_10), "Entry XL quantity should be 10");
        assertEquals(0, entryXsCount.compareTo(QTY_10), "Entry XS quantity should be 10");

        //create warehouse exit with size tracking
        DocumentResponseDto exitDocumentResponseDto = WarehouseCountExitTestHelper.createWithSizeTracking(warehouse, sizes, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(exitDocumentResponseDto, "ExitDocumentResponseDto should not be null");
        assertNotNull(exitDocumentResponseDto.id(), "ExitDocumentResponseDto id not be null");
        //check color quantities after warehouse exit
        BigDecimal exitXlCount = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal exitXsCount = MovementSummaryTestHelper.checkSizeQuantity(stockDto.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader());

        //assertions
        assertEquals(0, exitXlCount.compareTo(BigDecimal.ZERO), "Exit XL quantity should be 0 ");
        assertEquals(0, exitXsCount.compareTo(BigDecimal.ZERO), "Exit XS quantity should be 0 ");
    }

    /*---------------------Test with Serial Numbers--------------------*/

    @Test
    public void createWarehouseCountExitWithSerialNumbers_shouldPersistSerialQuantitiesInWarehouse() throws Exception {
        //prepare sizes
        var serials = List.of(SERIAL_1, SERIAL_2);

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSerialNumberTracking(mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseCountEntryTestHelper.createWithSerialNumberTracking(warehouse, serials, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");
        //check color quantities after warehouse entry
        BigDecimal sn1Count = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal sn2Count = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse.id(), mockMvc, objectMapper, authHeader());

        //assertions
        assertEquals(0, sn1Count.compareTo(BigDecimal.ONE), "SN:0001 quantity should be 1");
        assertEquals(0, sn2Count.compareTo(BigDecimal.ONE), "SN:0002 quantity should be 1");

        //create warehouse exit with size tracking
        List<UUID> serialNumberIds = new java.util.ArrayList<>(List.of());
        for (String serial : serials) {
            UUID serialId = SerialNumberCardTestHelper.getBySerialName(serial, stockDto.id(), mockMvc, objectMapper, authHeader()).id();
            serialNumberIds.add(serialId);
        }
        DocumentResponseDto exitDocumentResponseDto = WarehouseCountExitTestHelper.createWithSerialNumberTracking(warehouse, serialNumberIds, stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(exitDocumentResponseDto, "ExitDocumentResponseDto should not be null");
        assertNotNull(exitDocumentResponseDto.id(), "ExitDocumentResponseDto id not be null");
        //check color quantities after warehouse exit
        BigDecimal exitSn1Count = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal exitSn2Count = MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse.id(), mockMvc, objectMapper, authHeader());
        //assertions
        assertEquals(0, exitSn1Count.compareTo(BigDecimal.ZERO), "Exit SN:0001 quantity should be 0 " + exitSn1Count);
        assertEquals(0, exitSn2Count.compareTo(BigDecimal.ZERO), "Exit SN:0002 quantity should be 0 " + exitSn2Count);

    }

    /*---------------------Test with Batch Numbers--------------------*/

    /**
     * Test creating a warehouse count exit with batch tracking and verifying persistence.
     */
    @Test
    public void createWarehouseCountCountExitWithBatch_shouldPersistBatchInWarehouse() throws Exception {
        //create stock with batch tracking
        StockDto stockDto = StockTestHelper.createStockWithBatchTracking(BTC_001, mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        //get Batch
        BatchReadDto batchDto = BatchCardTestHelper.getBatchByBatchName(BTC_001, stockDto, mockMvc, objectMapper, authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto entryDocumentResponseDto = WarehouseCountEntryTestHelper.createWithBatchTracking(warehouse, batchDto.id(), stockDto, QTY_10, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(entryDocumentResponseDto, "Entry DocumentResponseDto should not be null");
        assertNotNull(entryDocumentResponseDto.id(), "Entry DocumentResponseDto id not be null");
        //check batch quantities after warehouse entry
        assert warehouse.id() != null;
        BigDecimal entryBtcQuantity = MovementSummaryTestHelper.checkBatchQuantity(batchDto.id(), warehouse.id(), mockMvc, objectMapper, authHeader());
        //assertions
        assertEquals(QTY_10, entryBtcQuantity, "Entry BTC_001 quantity should be 10");

        //create warehouse exit with batch tracking
        DocumentResponseDto exitDocumentResponseDto = WarehouseCountExitTestHelper.createWithBatchTracking(warehouse, batchDto.id(), stockDto, QTY_10, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(exitDocumentResponseDto, "Exit DocumentResponseDto should not be null");
        assertNotNull(exitDocumentResponseDto.id(), "Exit DocumentResponseDto id not be null");

        //check batch quantities after warehouse exit
        BigDecimal exitBtcQuantity = MovementSummaryTestHelper.checkBatchQuantity(batchDto.id(), warehouse.id(), mockMvc, objectMapper, authHeader());
        //assertions
        assertEquals(0, exitBtcQuantity.compareTo(BigDecimal.ZERO), "Exit BTC_001 quantity should be 0");

    }

}
