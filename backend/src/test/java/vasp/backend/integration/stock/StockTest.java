package vasp.backend.integration.stock;

import org.junit.jupiter.api.Test;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.StockListDto;
import vasp.backend.integration.BaseIntegrationTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertNotNull;

public class StockTest   extends BaseIntegrationTest {

    /**
     * Test creating a stock with random Colors , ColorGroups, Sizes , SizesGroups.
     */
    @Test
    public void createStock_shouldCreateStockWithRandomAttributes() throws Exception {
        StockTestHelper.create(mockMvc, objectMapper, authHeader());
    }


    @Test
    public void createStock_shouldValidateWhenPartialAndSerialNumberTrackingEnabled() throws Exception {
        StockTestHelper.testCreateWithPartialAndSerialNumberTracking(mockMvc, objectMapper, authHeader());
    }

    /**
     * Test retrieving a random stock.
     */
    @Test
    public void getRandomStock_shouldReturnValidStock() throws Exception {
        StockListDto stockDto =  StockTestHelper.getRandomFirstStock(mockMvc, objectMapper, authHeader());

        assertNotNull(stockDto, "StockDto should not be null");
        assertNotNull(stockDto.id(), "StockDto ID should not be null");

    }

    /**
     * Test creating a stock with color tracking.
     * method also creates the color groups and colors needed for the stock.
     * and returns the created stockDto
     * the method also test the stock list and stock get by id methods.
     */
    @Test
    public void createStockWithColorTracking_shouldCreateStockAndAssignColorGroup() throws Exception {
        // Define a list of colors to be used for color tracking
        List<String> listOfColors =  List.of("BLUE","RED","GREEN");
        // Create a stock with color tracking using the helper method
        StockDto stockDto =  StockTestHelper.createStockWithColorTracking(listOfColors,mockMvc, objectMapper, authHeader());
        // Assert that the created stockDto and its ID are not null
        assertNotNull(stockDto, "StockDto should not be null");
        assertNotNull(stockDto.colorGroup(), "StockDto colorGroup  not be null");
        assertNotNull(stockDto.id(), "StockDto ID should not be null");
    }
    /**
     * Test retrieving a stock by its ID.
     */
    @Test
    public void getStockById_shouldReturnExistingStock() throws Exception {
        StockDto stockDto =  StockTestHelper.testGetByIdMethod(mockMvc, objectMapper, authHeader());

        assertNotNull(stockDto, "StockDto should not be null");
        assertNotNull(stockDto.id(), "StockDto ID should not be null");
    }
}
