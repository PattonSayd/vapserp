package vasp.backend.controller.movement.summary;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto;
import vasp.backend.service.movement.serialNumber.SerialNumberMovementService;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/serial-number-movements/summary")
public class SerialNumberMovementSummaryController {
    private final SerialNumberMovementService serialNumberMovementService;

    public SerialNumberMovementSummaryController(SerialNumberMovementService serialNumberMovementService) {
        this.serialNumberMovementService = serialNumberMovementService;
    }

    @GetMapping("/getStockQuantity")
    public ResponseWrapper<List<SerialNumberQuantitySummaryDto>> getQuantityByStockIdAndWarehouseId(
            @RequestParam UUID stockId,
            @RequestParam UUID warehouseId) {

        // 🧮 Retrieve summarized quantity for specific stock and serialNumber (optionally by warehouse)
        List<SerialNumberQuantitySummaryDto> summaries = serialNumberMovementService.getStockQuantity(stockId, warehouseId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summaries);
    }

    @GetMapping("/getSerialNumberQuantity")
    public ResponseWrapper<List<SerialNumberQuantitySummaryDto>> getQuantityBySerialNumber(
            @RequestParam String serialNumber) {

        // 🧮 Retrieve summarized quantity for specific serialNumber (optionally by warehouse)
        List<SerialNumberQuantitySummaryDto> summaries = serialNumberMovementService.getSerialNumberQuantity(serialNumber);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summaries);
    }

    @GetMapping("/getSerialNumberQuantityWithWarehouse")
    public ResponseWrapper<BigDecimal> getQuantityBySerialNumberWithWarehouse(
            @RequestParam String serialNumber,
            @RequestParam UUID warehouseId) {

        BigDecimal count = serialNumberMovementService.getSerialNumberQuantityWithWarehouse(serialNumber, warehouseId);

        return ResponseWrapper.success(count);
    }


    @GetMapping("/getStockQuantityBySerialNumber")
    public ResponseWrapper<SerialNumberQuantitySummaryDto> checkSerialNumber(
            @RequestParam UUID stockId,
            @RequestParam String serialNumber) {

        // 🧮 Delegate to service layer to calculate serialNumber-based quantity
        SerialNumberQuantitySummaryDto summaryDto = serialNumberMovementService.checkByStockIdAndSerialNumber(stockId, serialNumber);
        return ResponseWrapper.success(summaryDto);
    }

    @GetMapping("/getStockQuantityByStock")
    public ResponseWrapper<List<SerialNumberQuantitySummaryDto>> getStockSerialNumberSummary(
            @RequestParam UUID stockId) {

        // 🧾 Retrieve aggregated serialNumber-wise quantity summary for the given stock
        List<SerialNumberQuantitySummaryDto> summary = serialNumberMovementService.getQuantityAllSerialNumbersSummaryByStock(stockId);

        // ✅ Wrap and return result in standardized response format
        return ResponseWrapper.success(summary);
    }
}
