package vasp.backend.service.movement.size;

import jakarta.persistence.EntityManager;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.movement.summary.SizeBalanceDto;
import vasp.backend.dto.movement.summary.SizeQuantitySummaryDto;
import vasp.backend.dto.movement.summary.StockSizeGroupBalanceDto;
import vasp.backend.entities.movement.SizeMovement;
import vasp.backend.entities.movement.StockMovementLine;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.enums.movement.MovementType;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.repositories.movement.SizeMovementRepository;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Service
public class SizeMovementService {

    private final SizeMovementRepository sizeMovementRepository;
    private final EntityManager entityManager;

    public SizeMovementService(SizeMovementRepository sizeMovementRepository, EntityManager entityManager) {
        this.sizeMovementRepository = sizeMovementRepository;
        this.entityManager = entityManager;
    }

    /**
     * 🧩 Builds and validates a list of {@link SizeMovement} entities based on
     * the provided size DTOs and their parent {@link StockMovementLine}.
     * <p>
     * This method converts each {@link PartialSizeCreateDto} entry into a
     * {@link SizeMovement} entity, assigning proper references for stock,
     * warehouses, and movement context. It ensures that each generated
     * {@code SizeMovement} is correctly linked to the parent line and
     * inherits its transactional metadata.
     * </p>
     * <ul>
     *   <li>🔹 Automatically links each {@code SizeMovement} to its parent {@code StockMovementLine}.</li>
     *   <li>🔹 Copies warehouse, stock, and quantity details from the parent line.</li>
     *   <li>🔹 Sets movement type as {@code IN} (default for inbound entries).</li>
     *   <li>🔹 Can be extended to include validation or balance checks.</li>
     * </ul>
     *
     * @param sizes  The list of size DTOs representing size-level movement details.
     * @param smLine The parent {@link StockMovementLine} entity to which the sizes belong.
     *
     * @return A fully constructed list of {@link SizeMovement} entities ready for persistence.
     */
    public List<SizeMovement> buildAndValidate(List<PartialSizeCreateDto> sizes, StockMovementLine smLine) {

        if (smLine.getSizes() != null) {
            smLine.getSizes().clear();
        }

        List<SizeMovement> movements = new ArrayList<>();

        boolean isInterWarehouse = smLine.getDocumentType() == StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER;

        // first pass (always)
        for (PartialSizeCreateDto size : sizes) {
            addMovement(smLine, size, movements, smLine.getFromWarehouse(), isInterWarehouse ? smLine.getShippingWarehouse() : smLine.getToWarehouse());
        }

        // second pass only if delivered + inter-warehouse
        if (isInterWarehouse && smLine.isDelivered()) {
            for (PartialSizeCreateDto size : sizes) {
                addMovement(smLine, size, movements, smLine.getShippingWarehouse(), smLine.getToWarehouse());
            }
        }

        return movements;
    }

    private void addMovement(StockMovementLine smLine, PartialSizeCreateDto size, List<SizeMovement> movements, Warehouse from, Warehouse to) {

        SizeMovement movement = new SizeMovement();
        movement.setStockMovementLine(smLine);
        movement.setSize(ref(Size.class, size.id()));
        movement.setFromWarehouse(from);
        movement.setToWarehouse(to);
        movement.setQuantity(size.count());
        movement.setStock(smLine.getStock());
        movement.setType(MovementType.IN);

        movements.add(movement);
    }

    /**
     * 📊 Retrieves the quantity summary for a specific stock and size,
     * optionally filtered by warehouse.
     * <p>
     * This service method delegates to {@link SizeMovementRepository#getQuantityByWarehouseSummary(UUID, UUID, UUID)}
     * to calculate the summarized quantity balance. If a {@code warehouseId} is provided,
     * the result is limited to that warehouse; otherwise, it returns the total balance
     * across all warehouses for the given stock and size.
     * </p>
     * <ul>
     *   <li>🔹 Useful for real-time stock checks by size (e.g., in POS or warehouse modules).</li>
     *   <li>🔹 Quantities are net values — IN movements minus OUT movements.</li>
     *   <li>🔹 The method is read-only and does not modify database state.</li>
     * </ul>
     *
     * @param stockId     The unique identifier of the stock item.
     * @param sizeId      The unique identifier of the size variant.
     * @param warehouseId (Optional) The warehouse ID to filter by. If {@code null}, totals across all warehouses are returned.
     *
     * @return A {@link SizeQuantitySummaryDto} containing the size, stock, and calculated quantity summary.
     */
    @Transactional(readOnly = true)
    public SizeQuantitySummaryDto checkQuantityBySizeSummary(UUID stockId, UUID sizeId, UUID warehouseId) {
        return sizeMovementRepository.getQuantityByWarehouseSummary(stockId, warehouseId, sizeId);
    }

    /**
     * 🧮 Checks the current stock quantity balance for a given stock item,
     * filtered by size and optionally by warehouse.
     * <p>
     * This method determines whether to retrieve the total quantity across
     * all warehouses or only for a specific warehouse. It delegates the actual
     * calculation to {@link SizeMovementRepository}, which performs the
     * SUM of movement quantities based on IN/OUT types.
     * </p>
     * <ul>
     *   <li>🔹 If {@code warehouseId} is provided → retrieves balance only for that warehouse.</li>
     *   <li>🔹 If {@code warehouseId} is {@code null} → retrieves the total balance across all warehouses.</li>
     * </ul>
     *
     * @param stockId     The unique identifier of the stock item.
     * @param sizeId      The unique identifier of the size variant.
     * @param warehouseId The unique identifier of the warehouse (optional).
     *
     * @return The current available quantity (never {@code null}, defaults to 0.0 if no records are found).
     */
    @Transactional(readOnly = true)
    public BigDecimal checkBySizeAndWarehouse(UUID stockId, UUID sizeId, UUID warehouseId) {

        // 🏭 When warehouseId is provided, fetch quantity only for that warehouse
        if (warehouseId != null) {
            return sizeMovementRepository.getCountByWarehouse(stockId, warehouseId, sizeId);
        }
        // 📦 Otherwise, get the total count across all warehouses for this stock & size
        else {
            return sizeMovementRepository.getTotalCount(stockId, sizeId);
        }
    }


    /**
     * 📊 Retrieves a summarized quantity breakdown for all sizes of a given stock item.
     * <p>
     * This method aggregates quantity balances per size for the specified {@code stockId}.
     * It delegates the actual calculation to {@link SizeMovementRepository#getQuantitySummary(UUID)},
     * which typically performs grouped aggregation queries (e.g., SUM by size).
     * </p>
     * <ul>
     *   <li>🔹 Each element in the result represents one size of the given stock item.</li>
     *   <li>🔹 The quantity values already account for IN and OUT stock movements.</li>
     *   <li>🔹 The method is read-only and does not modify database state.</li>
     * </ul>
     *
     * @param stockId The unique identifier of the stock item whose size-wise summary should be retrieved.
     *
     * @return A list of {@link SizeQuantitySummaryDto} objects containing the available quantity per size.
     * Returns an empty list if the stock item has no size-based movements.
     */
    @Transactional(readOnly = true)
    public List<SizeQuantitySummaryDto> getQuantityAllSizesSummaryByStock(UUID stockId) {
        // 📦 Delegate query execution to repository — grouped by size
        return sizeMovementRepository.getQuantitySummary(stockId);
    }

    @Transactional(readOnly = true)
    public List<SizeQuantitySummaryDto> getColorCountPerWarehouse(UUID stockId, UUID warehouseId) {
        // 📦 Delegate query execution to repository — grouped by size
        return sizeMovementRepository.getSizeCountPerWarehouse(stockId, warehouseId);
    }


    /// 🏗️ Helper to get entity reference by ID
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Transactional(readOnly = true)
    public StockSizeGroupBalanceDto checkQuantityBySizeGroupSummary(UUID stockId, UUID sizeGroupId, UUID warehouseId) {
        // Fetch basic entities
        Stock stock = ref(Stock.class, stockId);
        Warehouse warehouse = ref(Warehouse.class, warehouseId);
        SizeGroup sizeGroup = ref(SizeGroup.class, sizeGroupId);

        // Get size movements - now returns List<SizeBalanceDto> directly!
        List<SizeBalanceDto> sizes = sizeMovementRepository.findSizeMovementsByStockAndWarehouseAndSizeGroup(stockId, warehouseId, sizeGroupId);

        // Calculate totals
        BigDecimal totalIn = sizes.stream().map(SizeBalanceDto::totalIn)                // returns BigDecimal
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        BigDecimal totalOut = sizes.stream().map(SizeBalanceDto::totalOut).reduce(BigDecimal.ZERO, BigDecimal::add);

// balance = totalIn - totalOut
        BigDecimal balance = totalIn.subtract(totalOut);

        // Build and return result
        return new StockSizeGroupBalanceDto(stockId, stock.getName(), warehouseId, warehouse.getName(), sizeGroupId, sizeGroup.getName(), sizes, totalIn, totalOut, balance);
    }

    @Transactional(readOnly = true)
    public StockSizeGroupBalanceDto checkQuantityBySizeGroupWithoutWarehouseSummary(UUID stockId, UUID sizeGroupId) {
        // Fetch basic entities
        Stock stock = ref(Stock.class, stockId);
        SizeGroup sizeGroup = ref(SizeGroup.class, sizeGroupId);

        // Get size movements - now returns List<SizeBalanceDto> directly!
        List<SizeBalanceDto> sizes = sizeMovementRepository.findSizeMovementsByStockAndSizeGroup(stockId, sizeGroupId);


        // Calculate totals
        BigDecimal totalIn = sizes.stream().map(SizeBalanceDto::totalIn)                // returns BigDecimal
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        BigDecimal totalOut = sizes.stream().map(SizeBalanceDto::totalOut).reduce(BigDecimal.ZERO, BigDecimal::add);

// balance = totalIn - totalOut
        BigDecimal balance = totalIn.subtract(totalOut);

        // Build and return result
        return new StockSizeGroupBalanceDto(stockId, stock.getName(), null, null, sizeGroupId, sizeGroup.getName(), sizes, totalIn, totalOut, balance);
    }

    @Transactional
    public void updateSizeMovementsForDeliveryStatus(StockMovementLine smLine) {

        if (smLine.getSizes() == null || smLine.getSizes().isEmpty()) {
            return;
        }

        boolean isInterWarehouse = smLine.getDocumentType() == StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER;
        if (!isInterWarehouse) {
            // No update logic needed for non-inter-warehouse documents
            return;
        }

        Warehouse shippingWh = smLine.getShippingWarehouse();
        Warehouse toWh = smLine.getToWarehouse();

        if (smLine.isDelivered()) {
            // Delivered → movements that pointed to shipping should now point to final warehouse
            for (SizeMovement cm : smLine.getSizes()) {
                if (cm.getToWarehouse() == shippingWh) {
                    cm.setToWarehouse(toWh);
                    sizeMovementRepository.save(cm);
                }
            }
        } else {
            // Not delivered → revert second-pass movements back to shipping warehouse
            for (SizeMovement cm : smLine.getSizes()) {
                if (cm.getToWarehouse() == toWh) {
                    cm.setToWarehouse(shippingWh);
                    sizeMovementRepository.save(cm);
                }
            }
        }
    }
}