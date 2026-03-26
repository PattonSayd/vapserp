package vasp.backend.controller.movement.summary;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.movement.summary.ColorQuantitySummaryDto;
import vasp.backend.dto.movement.summary.StockColorGroupBalanceDto;
import vasp.backend.service.movement.color.ColorMovementService;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/color-movements/summary")
public class ColorMovementSummaryController {

    private final ColorMovementService colorMovementService;

    public ColorMovementSummaryController(ColorMovementService colorMovementService) {
        this.colorMovementService = colorMovementService;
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
     * @param colorId     The unique identifier of the size variant.
     * @param warehouseId (Optional) The warehouse ID to filter by. If omitted, total stock across all warehouses is returned.
     *
     * @return A {@link ResponseWrapper} containing a single {@link ColorQuantitySummaryDto}
     * representing the available quantity for the given stock and size.
     */
    @GetMapping("/getByColorAndWarehouse")
    public ResponseWrapper<ColorQuantitySummaryDto> getQuantityByColorIdSummary(
            @RequestParam UUID stockId,
            @RequestParam UUID colorId,
            @RequestParam UUID warehouseId) {

        // 🧮 Retrieve summarized quantity for specific stock and color (optionally by warehouse)
        ColorQuantitySummaryDto summary = colorMovementService.checkQuantityByColorSummary(stockId, colorId, warehouseId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summary);
    }


    /**
     * 🔍 Checks the available stock quantity for a given product and color,
     * optionally filtered by warehouse.
     * <p>
     * This endpoint allows checking the balance of a specific stock item and color.
     * If {@code warehouseId} is provided, the result will be limited to that warehouse;
     * otherwise, the total balance across all warehouses is returned.
     * </p>
     *
     * @param stockId     The unique identifier of the stock item.
     * @param colorId     The unique identifier of the color variant.
     * @param warehouseId (Optional) The unique identifier of the warehouse.
     *
     * @return The current available quantity for the specified stock and color.
     */
    @GetMapping("/checkStockByColor")
    public ResponseWrapper<BigDecimal> checkColor(
            @RequestParam UUID stockId,
            @RequestParam UUID colorId,
            @RequestParam(required = false)
            UUID warehouseId) {

        // 🧮 Delegate to service layer to calculate color-based quantity
        BigDecimal quantity = colorMovementService.checkByColorAndWarehouse(stockId, colorId, warehouseId);
        return ResponseWrapper.success(quantity);
    }

    /**
     * 📊 Retrieves a summarized quantity overview for all color variants
     * of a given stock item.
     * <p>
     * This endpoint provides a color-based quantity breakdown for a specific stock.
     * which returns a list of {@link ColorQuantitySummaryDto} objects — one for each co.
     * </p>
     * <ul>
     *   <li>🔹 Each summary entry contains co information and the corresponding available quantity.</li>
     *   <li>🔹 Quantities are already adjusted for IN and OUT stock movements.</li>
     *   <li>🔹 The endpoint is read-only and can be safely used for dashboards or stock checks.</li>
     * </ul>
     *
     * @param stockId The unique identifier of the stock item for which co-wise quantity summary should be retrieved.
     *
     * @return A {@link ResponseWrapper} containing a list of {@link ColorQuantitySummaryDto} objects.
     */
    @GetMapping("/getByStock")
    public ResponseWrapper<List<ColorQuantitySummaryDto>> getStockColorSummary(
            @RequestParam UUID stockId) {

        // 🧾 Retrieve aggregated color-wise quantity summary for the given stock
        List<ColorQuantitySummaryDto> summary = colorMovementService.getQuantityAllSizesSummaryByStock(stockId);

        // ✅ Wrap and return result in standardized response format
        return ResponseWrapper.success(summary);
    }

    @GetMapping("/getColorCountPerWarehouse")
    public ResponseWrapper<List<ColorQuantitySummaryDto>> getColorCountPerWarehouse(
            @RequestParam UUID stockId, @RequestParam UUID warehouseId) {

        // 🧾 Retrieve aggregated color-wise quantity summary for the given stock
        List<ColorQuantitySummaryDto> summary = colorMovementService.getColorCountPerWarehouse(stockId, warehouseId);

        // ✅ Wrap and return result in standardized response format
        return ResponseWrapper.success(summary);
    }

    @GetMapping("/getColorCountByColorGroupIdAndWarehouseId")
    public ResponseWrapper<StockColorGroupBalanceDto> getSizeCountByColorGroupId(
            @RequestParam UUID stockId, @RequestParam UUID colorGroupId, @RequestParam UUID warehouseId) {
        // 🧮 Retrieve summarized quantity for specific stock and size (optionally by warehouse)
        StockColorGroupBalanceDto summaries = colorMovementService.checkQuantityByColorGroupSummary(stockId, colorGroupId, warehouseId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summaries);
    }

    @GetMapping("/getColorCountByColorGroupId")
    public ResponseWrapper<StockColorGroupBalanceDto> getSizeCountByColorGroupIdWithoutWarehouse(
            @RequestParam UUID stockId, @RequestParam UUID colorGroupId) {
        // 🧮 Retrieve summarized quantity for specific stock and size (optionally by warehouse)
        StockColorGroupBalanceDto summaries = colorMovementService.checkQuantityByColorGroupWithoutWarehouseSummary(stockId, colorGroupId);

        // ✅ Wrap the result in a standardized response object
        return ResponseWrapper.success(summaries);
    }

}
