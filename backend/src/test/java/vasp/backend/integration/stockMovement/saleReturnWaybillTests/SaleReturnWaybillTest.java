package vasp.backend.integration.stockMovement.saleReturnWaybillTests;

import org.junit.jupiter.api.Test;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.currency.CurrencyDto;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.integration.BaseIntegrationTest;
import vasp.backend.integration.common.ColorAndQuantityDto;
import vasp.backend.integration.common.SizeAndQuantityDto;
import vasp.backend.integration.currencyTests.CurrencyTestHelper;
import vasp.backend.integration.customerTest.CustomerTestHelper;
import vasp.backend.integration.stock.StockTestHelper;
import vasp.backend.integration.stock.serialNumbers.SerialNumberCardTestHelper;
import vasp.backend.integration.stockMovement.baseMovementTests.MovementSummaryTestHelper;
import vasp.backend.integration.stockMovement.saleWaybillTests.SaleWaybillTestHelper;
import vasp.backend.integration.stockMovement.warehouseEntry.WarehouseEntryHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class SaleReturnWaybillTest extends BaseIntegrationTest {

    private static final String COLOR_BLACK = "BLACK";
    private static final String COLOR_WHITE = "WHITE";

    private static final String SIZE_XL = "XL";
    private static final String SIZE_XS = "XS";

    private static final BigDecimal QTY_10 = BigDecimal.valueOf(10);

    private static final String SERIAL_1 = "SN-001";
    private static final String SERIAL_2 = "SN-002";

    /* -------------------------------------------------------------
     * TESTS WITH COLORS
     * ------------------------------------------------------------- */

    /**
     * Test creating a sale-return waybill document using color tracking.
     */
    @Test
    public void createSaleReturnWaybillWithColors_shouldCreateDocumentSuccessfully() throws Exception {

        // Prepare colors
        var colorList = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.TEN),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.TEN)
        );

        // Extract the color names
        List<String> colorNames = colorList.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        // Create stock with color tracking enabled
        StockDto stock = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());

        // Fetch a warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());

        // Create a customer
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());

        // Fetch a currency
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Create a warehouse entry (incoming stock movement)
        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithColorTracking(
                warehouse, colorList, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc, "Entry document must not be null");
        assertNotNull(entryDoc.id(), "Entry document ID must not be null");

        // Validate color quantities after entry
        BigDecimal blackEntryQty = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal whiteEntryQty = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, blackEntryQty.compareTo(QTY_10), "BLACK quantity after entry should be 10");
        assertEquals(0, whiteEntryQty.compareTo(QTY_10), "WHITE quantity after entry should be 10");

        // Create sale-return waybill
        DocumentResponseDto saleReturnDoc = SaleReturnWaybillTestHelper.createWithColorTracking(
                warehouse, colorList, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleReturnDoc, "Sale-return document must not be null");
        assertNotNull(saleReturnDoc.id(), "Sale-return document ID must not be null");
    }

    /**
     * Test full flow: warehouse entry → sale waybill → sale-return waybill,
     * validating color quantities at each step.
     */
    @Test
    public void createSaleReturnWaybillWithColors_shouldPersistColorQuantitiesInWarehouse() throws Exception {

        // Prepare colors
        var colors = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.TEN),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.TEN)
        );

        // Extract color names
        List<String> colorNames = colors.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        // Create stock
        StockDto stock = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());

        // Warehouse, customer, currency
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Create warehouse entry
        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithColorTracking(
                warehouse, colors, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc);
        assertNotNull(entryDoc.id());

        // Validate quantities after entry
        BigDecimal blackAfterEntry = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal whiteAfterEntry = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, blackAfterEntry.compareTo(QTY_10));
        assertEquals(0, whiteAfterEntry.compareTo(QTY_10));

        // Create sale waybill
        DocumentResponseDto saleWaybill = SaleWaybillTestHelper.createWithColorTracking(
                warehouse, colors, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleWaybill);
        assertNotNull(saleWaybill.id());

        // After sale, quantities should be zero
        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader())
                        .compareTo(BigDecimal.ZERO)
        );
        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader())
                        .compareTo(BigDecimal.ZERO)
        );

        // Create sale-return waybill
        DocumentResponseDto returnDoc = SaleReturnWaybillTestHelper.createWithColorTracking(
                warehouse, colors, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(returnDoc);
        assertNotNull(returnDoc.id());

        // After return, quantities should be restored
        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader())
                        .compareTo(QTY_10)
        );
        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader())
                        .compareTo(QTY_10)
        );
    }

    /* -------------------------------------------------------------
     * TESTS WITH SIZES
     * ------------------------------------------------------------- */

    /**
     * Test creating a sale-return waybill using size tracking.
     */
    @Test
    public void createSaleReturnWaybillWithSizes_shouldCreateDocumentSuccessfully() throws Exception {

        var sizes = List.of(
                new SizeAndQuantityDto(SIZE_XL, BigDecimal.TEN),
                new SizeAndQuantityDto(SIZE_XS, BigDecimal.TEN)
        );

        List<String> sizeNames = sizes.stream()
                .map(SizeAndQuantityDto::sizeName)
                .toList();

        StockDto stock = StockTestHelper.createStockWithSizeTracking(sizeNames, mockMvc, objectMapper, authHeader());
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithSizeTracking(
                warehouse, sizes, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc);
        assertNotNull(entryDoc.id());

        BigDecimal xlQty = MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader());
        BigDecimal xsQty = MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader());

        assertEquals(0, xlQty.compareTo(QTY_10));
        assertEquals(0, xsQty.compareTo(QTY_10));

        DocumentResponseDto saleReturnDoc = SaleReturnWaybillTestHelper.createWithSizeTracking(
                warehouse, sizes, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleReturnDoc);
        assertNotNull(saleReturnDoc.id());
    }

    /**
     * Full flow test using size tracking:
     * entry → sale → sale-return
     */
    @Test
    public void createSaleReturnWaybillWithSizes_shouldPersistSizeQuantitiesInWarehouse() throws Exception {

        var sizes = List.of(
                new SizeAndQuantityDto(SIZE_XL, BigDecimal.TEN),
                new SizeAndQuantityDto(SIZE_XS, BigDecimal.TEN)
        );

        List<String> sizeNames = sizes.stream().map(SizeAndQuantityDto::sizeName).toList();

        StockDto stock = StockTestHelper.createStockWithSizeTracking(sizeNames, mockMvc, objectMapper, authHeader());
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Entry
        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithSizeTracking(
                warehouse, sizes, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc);
        assertNotNull(entryDoc.id());

        // Validate entry quantities
        assertEquals(0, MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(QTY_10));
        assertEquals(0, MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(QTY_10));

        // Sale
        DocumentResponseDto saleDoc = SaleWaybillTestHelper.createWithSizeTracking(
                warehouse, sizes, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleDoc);
        assertNotNull(saleDoc.id());

        assertEquals(0, MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ZERO));
        assertEquals(0, MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ZERO));

        // Sale-return
        DocumentResponseDto returnDoc = SaleReturnWaybillTestHelper.createWithSizeTracking(
                warehouse, sizes, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(returnDoc);
        assertNotNull(returnDoc.id());

        assertEquals(0, MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(QTY_10));
        assertEquals(0, MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(QTY_10));
    }

    /* -------------------------------------------------------------
     * TESTS WITH SERIAL NUMBERS
     * ------------------------------------------------------------- */

    @Test
    public void createSaleReturnWaybillWithSerialNumbers_shouldPersistSerialQuantitiesInWarehouse() throws Exception {

        var serials = List.of(SERIAL_1, SERIAL_2);

        StockDto stock = StockTestHelper.createStockWithSerialNumberTracking(mockMvc, objectMapper, authHeader());
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Entry
        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithSerialNumberTracking(
                warehouse, serials, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc);
        assertNotNull(entryDoc.id());

        // After entry, each serial should have quantity = 1
        assertEquals(0, MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ONE));
        assertEquals(0, MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ONE));

        // Resolve serial number IDs
        List<UUID> serialIds = new ArrayList<>(List.of());
        for (String serial : serials) {
            UUID serialId = SerialNumberCardTestHelper.getBySerialName(serial, stock.id(), mockMvc, objectMapper, authHeader()).id();
            serialIds.add(serialId);
        }

        // Sale
        DocumentResponseDto saleDoc = SaleWaybillTestHelper.createWithSerialNumberTracking(
                warehouse, serialIds, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleDoc);
        assertNotNull(saleDoc.id());

        assertEquals(0, MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ZERO));
        assertEquals(0, MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ZERO));

        // Sale-return
        DocumentResponseDto returnDoc = SaleReturnWaybillTestHelper.createWithSerialNumberTracking(
                warehouse, serialIds, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(returnDoc);
        assertNotNull(returnDoc.id());

        // After return, quantity restored to 1
        assertEquals(0, MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ONE));
        assertEquals(0, MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse.id(), mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ONE));
    }
}
