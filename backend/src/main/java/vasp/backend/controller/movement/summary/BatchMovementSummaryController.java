package vasp.backend.controller.movement.summary;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.service.movement.common.StockMovementService;

import java.math.BigDecimal;
import java.util.UUID;

@RestController
@RequestMapping("/api/batch-movements/summary")
public class BatchMovementSummaryController {

    private final StockMovementService stockMovementService;

    public BatchMovementSummaryController(StockMovementService stockMovementService) {
        this.stockMovementService = stockMovementService;
    }

    @GetMapping("/getStockBatchQuantityByWarehouseId")
    public ResponseWrapper<BigDecimal> getStockBatchQuantityByWarehouseId(
            @RequestParam UUID warehouseId,
            @RequestParam UUID batchId) {
        // 🧮 Retrieve summarized quantity for specific stock and serialNumber (optionally by warehouse)
         BigDecimal bigDecimal =  stockMovementService.getAvailableStockBatch(warehouseId, batchId);

        return ResponseWrapper.success(bigDecimal);
    }

}
