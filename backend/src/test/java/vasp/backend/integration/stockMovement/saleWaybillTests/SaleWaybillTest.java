package vasp.backend.integration.stockMovement.saleWaybillTests;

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
import vasp.backend.integration.stockMovement.warehouseEntry.WarehouseEntryHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class SaleWaybillTest extends BaseIntegrationTest {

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
     * Test creating a sale waybill (warehouse exit) using color tracking.
     */
    @Test
    public void createSaleWaybillWithColors_shouldCreateDocumentSuccessfully() throws Exception {

        // Prepare colors
        var colors = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.TEN),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.TEN)
        );

        // Extract color names
        List<String> colorNames = colors.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        // Create stock with color tracking
        StockDto stock = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());

        // Load warehouse, customer, and currency
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Create warehouse entry (incoming stock)
        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithColorTracking(
                warehouse, colors, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc, "Entry document must not be null");
        assertNotNull(entryDoc.id(), "Entry document ID must not be null");

        // Check quantities after entry
        BigDecimal blackAfterEntry = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal whiteAfterEntry = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, blackAfterEntry.compareTo(QTY_10), "BLACK quantity after entry should be 10");
        assertEquals(0, whiteAfterEntry.compareTo(QTY_10), "WHITE quantity after entry should be 10");

        // Create sale waybill (warehouse exit)
        DocumentResponseDto saleDoc = SaleWaybillTestHelper.createWithColorTracking(
                warehouse, colors, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleDoc, "Sale waybill must not be null");
        assertNotNull(saleDoc.id(), "Sale waybill ID must not be null");
    }

    /**
     * Full flow: warehouse entry → sale waybill,
     * validating color quantities before and after the sale.
     */
    @Test
    public void createSaleWaybillWithColors_shouldPersistColorQuantitiesInWarehouse() throws Exception {

        // Prepare colors
        var colors = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.TEN),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.TEN)
        );

        List<String> colorNames = colors.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        StockDto stock = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Entry
        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithColorTracking(
                warehouse, colors, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc);
        assertNotNull(entryDoc.id());

        BigDecimal blackEntryQty = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal whiteEntryQty = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, blackEntryQty.compareTo(QTY_10));
        assertEquals(0, whiteEntryQty.compareTo(QTY_10));

        // Sale — should reduce stock to 0
        DocumentResponseDto saleDoc = SaleWaybillTestHelper.createWithColorTracking(
                warehouse, colors, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleDoc);
        assertNotNull(saleDoc.id());

        BigDecimal blackAfterSale = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_BLACK, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal whiteAfterSale = MovementSummaryTestHelper.checkColorQuantity(
                stock.id(), COLOR_WHITE, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, blackAfterSale.compareTo(BigDecimal.ZERO), "BLACK quantity after sale should be 0");
        assertEquals(0, whiteAfterSale.compareTo(BigDecimal.ZERO), "WHITE quantity after sale should be 0");
    }

    /* -------------------------------------------------------------
     * TESTS WITH SIZES
     * ------------------------------------------------------------- */

    /**
     * Test creating a sale waybill using size tracking.
     */
    @Test
    public void createSaleWaybillWithSizes_shouldCreateDocumentSuccessfully() throws Exception {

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

        // Entry
        DocumentResponseDto entryDoc = WarehouseEntryHelper.createWithSizeTracking(
                warehouse, sizes, stock, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(entryDoc);
        assertNotNull(entryDoc.id());

        BigDecimal xlAfterEntry = MovementSummaryTestHelper.checkSizeQuantity(
                stock.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal xsAfterEntry = MovementSummaryTestHelper.checkSizeQuantity(
                stock.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, xlAfterEntry.compareTo(QTY_10), "XL quantity after entry should be 10");
        assertEquals(0, xsAfterEntry.compareTo(QTY_10), "XS quantity after entry should be 10");

        // Sale waybill creation
        DocumentResponseDto saleDoc = SaleWaybillTestHelper.createWithSizeTracking(
                warehouse, sizes, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleDoc);
        assertNotNull(saleDoc.id());
    }

    /**
     * Full flow: entry → sale,
     * validating size quantities throughout the process.
     */
    @Test
    public void createSaleWaybillWithSizes_shouldPersistSizeQuantitiesInWarehouse() throws Exception {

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

        BigDecimal xlEntryQty = MovementSummaryTestHelper.checkSizeQuantity(
                stock.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal xsEntryQty = MovementSummaryTestHelper.checkSizeQuantity(
                stock.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, xlEntryQty.compareTo(QTY_10));
        assertEquals(0, xsEntryQty.compareTo(QTY_10));

        // Sale — should reduce size quantities to 0
        DocumentResponseDto saleDoc = SaleWaybillTestHelper.createWithSizeTracking(
                warehouse, sizes, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(saleDoc);
        assertNotNull(saleDoc.id());

        BigDecimal xlAfterSale = MovementSummaryTestHelper.checkSizeQuantity(
                stock.id(), SIZE_XL, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal xsAfterSale = MovementSummaryTestHelper.checkSizeQuantity(
                stock.id(), SIZE_XS, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, xlAfterSale.compareTo(BigDecimal.ZERO), "XL quantity after sale should be 0");
        assertEquals(0, xsAfterSale.compareTo(BigDecimal.ZERO), "XS quantity after sale should be 0");
    }

    /* -------------------------------------------------------------
     * TESTS WITH SERIAL NUMBERS
     * ------------------------------------------------------------- */

    @Test
    public void createSaleWaybillWithSerialNumbers_shouldPersistSerialQuantitiesInWarehouse() throws Exception {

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

        BigDecimal sn1AfterEntry = MovementSummaryTestHelper.checkSerialNumberQuantity(
                SERIAL_1, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal sn2AfterEntry = MovementSummaryTestHelper.checkSerialNumberQuantity(
                SERIAL_2, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, sn1AfterEntry.compareTo(BigDecimal.ONE), "SN-001 quantity after entry should be 1");
        assertEquals(0, sn2AfterEntry.compareTo(BigDecimal.ONE), "SN-002 quantity after entry should be 1");

        // Convert serial names → IDs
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

        BigDecimal sn1AfterSale = MovementSummaryTestHelper.checkSerialNumberQuantity(
                SERIAL_1, warehouse.id(), mockMvc, objectMapper, authHeader()
        );
        BigDecimal sn2AfterSale = MovementSummaryTestHelper.checkSerialNumberQuantity(
                SERIAL_2, warehouse.id(), mockMvc, objectMapper, authHeader()
        );

        assertEquals(0, sn1AfterSale.compareTo(BigDecimal.ZERO), "SN-001 quantity after sale should be 0");
        assertEquals(0, sn2AfterSale.compareTo(BigDecimal.ZERO), "SN-002 quantity after sale should be 0");
    }
}
