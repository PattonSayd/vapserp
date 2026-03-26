package vasp.backend.controller.movement.summary;

import org.apache.coyote.Response;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.movement.summary.SizeQuantitySummaryDto;
import vasp.backend.dto.movement.summary.StockSizeGroupBalanceDto;
import vasp.backend.service.movement.size.SizeMovementService;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/size-movements/summary")
public class SizeMovementSummaryController {

    private final SizeMovementService sizeMovementService;

    public SizeMovementSummaryController(SizeMovementService sizeMovementService) {
        this.sizeMovementService = sizeMovementService;
    }

    /**
     * 📊 Retrieves the quantity summary for a specific stock and size combination,
     * optionally filtered by warehouse.
     * <p>
     * This endpoint returns the current quantity balance for the specified stock item
     * and size. If {@code warehouseId} is provided, the balance is calculated only for that
     * warehouse; otherwise, it represents the total across all warehouses.
     * </p>
     * <ul>
     *   <li>🔹 Useful for checking size-level stock availability.</li>
     *   <li>🔹 Quantities are already netted (IN - OUT movements).</li>
     *   <li>🔹 Can be used for real-time stock checks in POS or warehouse UIs.</li>
     * </ul>
     *
     * @param stockId     The unique identifier of the stock item.
     * @param sizeId      The unique identifier of the size variant.
     * @param warehouseId (Optional) The warehouse ID to filter by. If omitted, total stock across all warehouses is returned.
     *
     * @return A {@link ResponseWrapper} containing a single {@link SizeQuantitySummaryDto}
     * representing the available quantity for the given stock and size.
     */
    @GetMapping("/getBySizeAndWarehouse")
    public ResponseWrapper<SizeQuantitySummaryDto> getQuantityBySizeIdSummary(
            @RequestParam UUID stockId,
            @RequestParam UUID sizeId,
            @RequestParam UUID warehouseId) {

        // 🧮 Retrieve summarized quantity for specific stock and size (optionally by warehouse)
        SizeQuantitySummaryDto summary = sizeMovementService.checkQuantityBySizeSummary(stockId, sizeId, warehouseId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summary);
    }


    /**
     * 🔍 Checks the available stock quantity for a given product and size,
     * optionally filtered by warehouse.
     * <p>
     * This endpoint allows checking the balance of a specific stock item and size.
     * If {@code warehouseId} is provided, the result will be limited to that warehouse;
     * otherwise, the total balance across all warehouses is returned.
     * </p>
     *
     * @param stockId     The unique identifier of the stock item.
     * @param sizeId      The unique identifier of the size variant.
     * @param warehouseId (Optional) The unique identifier of the warehouse.
     *
     * @return The current available quantity for the specified stock and size.
     */
    @GetMapping("/checkStockBySize")
    public ResponseWrapper<BigDecimal> checkSize(
            @RequestParam UUID stockId,
            @RequestParam UUID sizeId,
            @RequestParam(required = false) UUID warehouseId) {

        // 🧮 Delegate to service layer to calculate size-based quantity
        BigDecimal bigDecimal =  sizeMovementService.checkBySizeAndWarehouse(stockId, sizeId, warehouseId);
        // ✅ Wrap and return the result
        return ResponseWrapper.success(bigDecimal);
    }

    /**
     * 📊 Retrieves a summarized quantity overview for all size variants
     * of a given stock item.
     * <p>
     * This endpoint provides a size-based quantity breakdown for a specific stock.
     * It delegates the aggregation logic to {@link SizeMovementService#getQuantityAllSizesSummaryByStock(UUID)},
     * which returns a list of {@link SizeQuantitySummaryDto} objects — one for each size.
     * </p>
     * <ul>
     *   <li>🔹 Each summary entry contains size information and the corresponding available quantity.</li>
     *   <li>🔹 Quantities are already adjusted for IN and OUT stock movements.</li>
     *   <li>🔹 The endpoint is read-only and can be safely used for dashboards or stock checks.</li>
     * </ul>
     *
     * @param stockId The unique identifier of the stock item for which size-wise quantity summary should be retrieved.
     *
     * @return A {@link ResponseWrapper} containing a list of {@link SizeQuantitySummaryDto} objects.
     */
    @GetMapping("/getByStock")
    public ResponseWrapper<List<SizeQuantitySummaryDto>> getStockSizeSummary(
            @RequestParam UUID stockId) {

        // 🧾 Retrieve aggregated size-wise quantity summary for the given stock
        List<SizeQuantitySummaryDto> summary = sizeMovementService.getQuantityAllSizesSummaryByStock(stockId);

        // ✅ Wrap and return result in standardized response format
        return ResponseWrapper.success(summary);
    }


    @GetMapping("/getSizeCountPerWarehouse")
    public ResponseWrapper<List<SizeQuantitySummaryDto>> getColorCountPerWarehouse(
            @RequestParam UUID stockId, @RequestParam UUID warehouseId) {

        // 🧾 Retrieve aggregated color-wise quantity summary for the given stock
        List<SizeQuantitySummaryDto> summary = sizeMovementService.getColorCountPerWarehouse(stockId, warehouseId);

        // ✅ Wrap and return result in standardized response format
        return ResponseWrapper.success(summary);
    }


    @GetMapping("/getSizeCountBySizeGroupIdAndWarehouseId")
    public ResponseWrapper<StockSizeGroupBalanceDto> getSizeCountBySizeGroupId(
            @RequestParam UUID stockId, @RequestParam UUID sizeGroupId, @RequestParam UUID warehouseId) {
        // 🧮 Retrieve summarized quantity for specific stock and size (optionally by warehouse)
        StockSizeGroupBalanceDto summaries = sizeMovementService.checkQuantityBySizeGroupSummary(stockId, sizeGroupId, warehouseId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summaries);
    }

    @GetMapping("/getSizeCountBySizeGroupId")
    public ResponseWrapper<StockSizeGroupBalanceDto> getSizeCountBySizeGroupIdWithoutWarehouse(
            @RequestParam UUID stockId, @RequestParam UUID sizeGroupId) {
        // 🧮 Retrieve summarized quantity for specific stock and size (optionally by warehouse)
        StockSizeGroupBalanceDto summaries = sizeMovementService.checkQuantityBySizeGroupWithoutWarehouseSummary(stockId, sizeGroupId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summaries);
    }

}
