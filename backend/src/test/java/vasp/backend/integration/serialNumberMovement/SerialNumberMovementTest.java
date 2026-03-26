package vasp.backend.integration.serialNumberMovement;

import org.junit.jupiter.api.Test;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.integration.BaseIntegrationTest;
import vasp.backend.integration.stock.StockTestHelper;
import vasp.backend.integration.stockMovement.baseMovementTests.MovementSummaryTestHelper;
import vasp.backend.integration.stockMovement.warehouseEntry.WarehouseEntryHelper;
import vasp.backend.integration.warehouse.WarehouseTestHelper;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class SerialNumberMovementTest extends BaseIntegrationTest {

    @Test
    public void test_delete_serial_number_with_existing_movement() throws Exception {

        //prepare sizes
        var sizes = List.of("SN:0001","SN:0002");

        //create stock with color tracking
        StockDto stockDto = StockTestHelper.createStockWithSerialNumberTracking( mockMvc, objectMapper, authHeader());
        //get warehouse
        WarehouseDto warehouse = WarehouseTestHelper.getRandom(mockMvc, objectMapper,authHeader());
        //create warehouse entry with size tracking
        DocumentResponseDto documentResponseDto = WarehouseEntryHelper.createWithSerialNumberTracking(warehouse,sizes,stockDto, mockMvc, objectMapper, authHeader());
        //assertions
        assertNotNull(documentResponseDto, "DocumentResponseDto should not be null");
        assertNotNull(documentResponseDto.id(), "DocumentResponseDto id not be null");
        //check color quantities after warehouse entry
        BigDecimal sn1Count =  MovementSummaryTestHelper.checkSerialNumberQuantity("SN:0001",warehouse.id(),mockMvc,objectMapper,authHeader());
        BigDecimal sn2Count =  MovementSummaryTestHelper.checkSerialNumberQuantity("SN:0002",warehouse.id(),mockMvc,objectMapper,authHeader());

        //assertions
        assertEquals(0, sn1Count.compareTo(BigDecimal.ONE), "SN:0001 quantity should be 1");
        assertEquals(0, sn2Count.compareTo(BigDecimal.ONE), "SN:0002 quantity should be 1");

        SerialNumberMovementTestHelper.createTestRemoveWhenSerialNumberHasMovement("SN:0001",stockDto.id(),mockMvc, objectMapper, authHeader());
    }

    @Test
    public void testGetRandomData() throws Exception {
//       BarcodeTestHelper.getRandom(mockMvc, objectMapper, authHeader());
    }
}
