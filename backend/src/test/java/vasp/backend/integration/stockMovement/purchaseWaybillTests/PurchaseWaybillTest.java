package vasp.backend.integration.stockMovement.purchaseWaybillTests;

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
import vasp.backend.integration.stockMovement.baseMovementTests.MovementSummaryTestHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class PurchaseWaybillTest extends BaseIntegrationTest {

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
     * Test creating a purchase waybill using color tracking.
     */
    @Test
    public void createPurchaseWaybillWithColors_shouldCreateDocumentSuccessfully() throws Exception {

        // Prepare colors
        var colors = List.of(
                new ColorAndQuantityDto(COLOR_BLACK, BigDecimal.TEN),
                new ColorAndQuantityDto(COLOR_WHITE, BigDecimal.TEN)
        );

        // Extract color names
        List<String> colorNames = colors.stream()
                .map(ColorAndQuantityDto::colorName)
                .toList();

        // Create stock with color tracking enabled
        StockDto stock = StockTestHelper.createStockWithColorTracking(colorNames, mockMvc, objectMapper, authHeader());

        // Load warehouse, customer, currency
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Create the purchase waybill
        DocumentResponseDto purchaseDoc = PurchaseWaybillTestHelper.createWithColorTracking(
                warehouse, colors, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(purchaseDoc, "Purchase waybill document must not be null");
        assertNotNull(purchaseDoc.id(), "Purchase waybill ID must not be null");

        // Validate warehouse stock after entry
        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_BLACK, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(QTY_10),
                "BLACK quantity after entry should be 10");

        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_WHITE, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(QTY_10),
                "WHITE quantity after entry should be 10");
    }

    /**
     * Full flow test with color tracking:
     * entry → sale → purchase waybill (return),
     * verifying stock quantities at each step.
     */
    @Test
    public void createPurchaseWaybillWithColors_shouldPersistColorQuantitiesInWarehouse() throws Exception {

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

        // Purchase waybill — stock should return to 10
        DocumentResponseDto returnDoc = PurchaseWaybillTestHelper.createWithColorTracking(
                warehouse, colors, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(returnDoc);
        assertNotNull(returnDoc.id());

        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_BLACK, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(QTY_10));

        assertEquals(0,
                MovementSummaryTestHelper.checkColorQuantity(stock.id(), COLOR_WHITE, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(QTY_10));
    }

    /* -------------------------------------------------------------
     * TESTS WITH SIZES
     * ------------------------------------------------------------- */

    /**
     * Test creating a purchase waybill using size tracking.
     */
    @Test
    public void createPurchaseWaybillWithSizes_shouldCreateDocumentSuccessfully() throws Exception {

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

        // Purchase waybill
        DocumentResponseDto purchaseDoc = PurchaseWaybillTestHelper.createWithSizeTracking(
                warehouse, sizes, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(purchaseDoc);
        assertNotNull(purchaseDoc.id());
    }

    /**
     * Full flow with size tracking:
     * entry → sale → purchase waybill
     * verifying warehouse quantities after each action.
     */
    @Test
    public void createPurchaseWaybillWithSizes_shouldPersistSizeQuantitiesInWarehouse() throws Exception {

        var sizes = List.of(
                new SizeAndQuantityDto(SIZE_XL, BigDecimal.TEN),
                new SizeAndQuantityDto(SIZE_XS, BigDecimal.TEN)
        );

        List<String> sizeNames = sizes.stream().map(SizeAndQuantityDto::sizeName).toList();

        StockDto stock = StockTestHelper.createStockWithSizeTracking(sizeNames, mockMvc, objectMapper, authHeader());
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());

        // Purchase waybill — restore quantities
        DocumentResponseDto returnDoc = PurchaseWaybillTestHelper.createWithSizeTracking(
                warehouse, sizes, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(returnDoc);
        assertNotNull(returnDoc.id());

        assertEquals(0,
                MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XL, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(QTY_10));

        assertEquals(0,
                MovementSummaryTestHelper.checkSizeQuantity(stock.id(), SIZE_XS, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(QTY_10));
    }

    /* -------------------------------------------------------------
     * TESTS WITH SERIAL NUMBERS
     * ------------------------------------------------------------- */

    @Test
    public void createPurchaseWaybillWithSerialNumbers_shouldPersistSerialQuantitiesInWarehouse() throws Exception {

        var serials = List.of(SERIAL_1, SERIAL_2);

        StockDto stock = StockTestHelper.createStockWithSerialNumberTracking(mockMvc, objectMapper, authHeader());
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper, authHeader());
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader());
        CurrencyDto currency = CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader());


        // Purchase waybill — serials restored
        DocumentResponseDto returnDoc = PurchaseWaybillTestHelper.createWithSerialNumberTracking(
                warehouse, serials, stock, customer, currency, mockMvc, objectMapper, authHeader()
        );

        assertNotNull(returnDoc);
        assertNotNull(returnDoc.id());

        assertEquals(0,
                MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_1, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ONE));

        assertEquals(0,
                MovementSummaryTestHelper.checkSerialNumberQuantity(SERIAL_2, warehouse.id(),
                        mockMvc, objectMapper, authHeader()).compareTo(BigDecimal.ONE));
    }
}
