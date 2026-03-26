package vasp.backend.service.movement.common;

import org.springframework.stereotype.Service;
import vasp.backend.dto.movement.summary.StockQuantitySummaryDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.movement.StockMovementRepository;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.batch.BatchService;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Service
public class StockMovementService extends BaseService<StockMovement, StockMovementRepository> {

    private static final String businessOperation = ModuleItemEnum.STOCK_MOVEMENT_LEDGER.name();

    private final StockService stockService;
    private final WarehouseService warehouseService;
    private final BatchService batchService;

    public StockMovementService(StockMovementRepository stockMovementRepository,
                                PrivilegeService privilegeService,
                                UserService userService,
                                StockService stockService,
                                WarehouseService warehouseService, BatchService batchService) {
        super(stockMovementRepository, privilegeService, userService);
        this.stockService = stockService;
        this.warehouseService = warehouseService;
        this.batchService = batchService;
    }

    /**
     * Get available stock quantity for a specific stock in a specific warehouse
     *
     * @param stockId     UUID of the stock
     * @param warehouseId UUID of the warehouse
     * @return StockQuantitySummaryDto containing stock and warehouse details along with available quantity
     */
    public StockQuantitySummaryDto getAvailableStock(UUID stockId, UUID warehouseId) {

        String stockName = stockService.findDtoById(stockId)
                .orElseThrow(() -> new NotFoundException("Stock not found: " + stockId))
                .name();

        String warehouseName = warehouseService.findById(warehouseId)
                .orElseThrow(() -> new NotFoundException("Warehouse not found: " + warehouseId))
                .name();

        return new StockQuantitySummaryDto(
                stockId,
                stockName,
                warehouseId,
                warehouseName,
                repository.getAvailableStock(stockId, warehouseId)
        );
    }

    /**
     * Get available stock quantity for a specific stock in a specific warehouse
     *
     * @param warehouseId     UUID of the stock
     * @param batchId UUID of the warehouse
     * @return StockQuantitySummaryDto containing stock and warehouse details along with available quantity
     */
    public BigDecimal getAvailableStockBatch(UUID warehouseId, UUID batchId) {

         warehouseService.findById(warehouseId)
                .orElseThrow(() -> new NotFoundException("Warehouse not found: " + warehouseId));

        batchService.findDtoById(batchId)
                .orElseThrow(() -> new NotFoundException("Batch not found: " + batchId));

         return repository.getAvailableStockBatchByWarehouse(batchId,warehouseId);
    }

    /**
     * Get available stock quantity for a specific stock across all warehouses
     *
     * @param stockId UUID of the stock
     * @return StockQuantitySummaryDto containing stock details along with total available quantity
     */
    public StockQuantitySummaryDto getAvailableStockWithoutWarehouse(UUID stockId) {
        String stockName = stockService.findDtoById(stockId)
                .orElseThrow(() -> new NotFoundException("Stock not found: " + stockId))
                .name();

        return new StockQuantitySummaryDto(
                stockId,
                stockName,
                null,
                null,
                repository.getAvailableStockWithoutWarehouse(stockId)
        );
    }

    public BigDecimal getAvailableStockByWarehouseList(UUID stockId, List<UUID> warehouseIdList) {

        return repository.getAvailableStockByWarehouseList(stockId,warehouseIdList);
    }

    // ------------------------------- Helpers --------------------------------

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
