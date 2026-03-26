package vasp.backend.controller.movement.summary;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.movement.summary.StockQuantitySummaryDto;
import vasp.backend.service.movement.common.StockMovementService;

import java.util.UUID;

@RestController
@RequestMapping("/api/stock-movement/summary")
public class StockSummaryController {
    private final StockMovementService stockMovementService;

    public StockSummaryController(StockMovementService stockMovementService) {
        this.stockMovementService = stockMovementService;
    }

    @GetMapping("/getStockQuantityByWarehouseId")
    public ResponseWrapper<StockQuantitySummaryDto> getStockQuantityByWarehouseIdSummary(
            @RequestParam UUID stockId,
            @RequestParam UUID warehouseId) {

        // 🧮 Retrieve summarized quantity for specific stock and serialNumber (optionally by warehouse)
        StockQuantitySummaryDto summary = stockMovementService.getAvailableStock(stockId, warehouseId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summary);
    }



    @GetMapping("/getStockQuantity")
    public ResponseWrapper<StockQuantitySummaryDto> getStockQuantitySummary(
            @RequestParam UUID stockId) {

        // 🧮 Retrieve summarized quantity for specific stock and serialNumber (optionally by warehouse)
        StockQuantitySummaryDto summary = stockMovementService.getAvailableStockWithoutWarehouse(stockId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summary);
    }

}
