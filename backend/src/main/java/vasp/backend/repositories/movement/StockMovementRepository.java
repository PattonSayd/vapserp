package vasp.backend.repositories.movement;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.repositories.security.BaseRepository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface StockMovementRepository
        extends BaseRepository<StockMovement>, JpaSpecificationExecutor<StockMovement> {


    Optional<StockMovement> findByIdAndDocumentTypeOrderByCreatedAtDesc(UUID id, StockDocumentType documentType);


    @Query(value = """
            SELECT COALESCE(SUM(
                CASE
                    -- (IN)
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 0 AND su.main_unit = true THEN sm.smv_quantity
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 0 AND su.main_unit = false THEN sm.smv_quantity*su.coefficient
                    -- (OUT)
                    WHEN sm.smv_from_warehouse_id = :warehouseId AND sm.smv_movement_type = 1 AND su.main_unit = true  THEN -sm.smv_quantity
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 0 AND su.main_unit = false THEN sm.smv_quantity*su.coefficient
                    -- Transfer
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = true AND su.main_unit = true  THEN sm.smv_quantity
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = true AND su.main_unit = false  THEN sm.smv_quantity*su.coefficient
                    WHEN sm.smv_from_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND su.main_unit = true  THEN -sm.smv_quantity
                    WHEN sm.smv_from_warehouse_id = :warehouseId AND sm.smv_movement_type = 2  AND su.main_unit = false THEN -sm.smv_quantity*su.coefficient
                    WHEN sm.smv_shipping_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = false AND su.main_unit = true  THEN sm.smv_quantity
                    WHEN sm.smv_shipping_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = false AND su.main_unit = false  THEN sm.smv_quantity*su.coefficient
                    ELSE 0
                END
            ), 0)
            FROM stock_movement_lines sm
            LEFT JOIN stock_units su on su.id = sm.smv_stock_unit_id
            WHERE sm.smv_product_id = :stockId
            """, nativeQuery = true)
    BigDecimal getAvailableStock(@Param("stockId") UUID stockId,
                                 @Param("warehouseId") UUID warehouseId);


    @Query(value = """
    SELECT COALESCE(SUM(
        CASE
            -- (IN)
            WHEN sm.smv_to_warehouse_id IN (:warehouseIds)
                AND sm.smv_movement_type = 0
                THEN sm.smv_quantity

            -- (OUT)
            WHEN sm.smv_from_warehouse_id IN (:warehouseIds)
                AND sm.smv_movement_type = 1
                THEN -sm.smv_quantity

            -- Transfer (Delivered IN)
            WHEN sm.smv_to_warehouse_id IN (:warehouseIds)
                AND sm.smv_movement_type = 2
                AND sm.smv_shipping_delivered = true
                THEN sm.smv_quantity

            -- Transfer (OUT)
            WHEN sm.smv_from_warehouse_id IN (:warehouseIds)
                AND sm.smv_movement_type = 2
                THEN -sm.smv_quantity

            -- Transfer (Waiting / reserved stock)
            WHEN sm.smv_shipping_warehouse_id IN (:warehouseIds)
                AND sm.smv_movement_type = 2
                AND sm.smv_shipping_delivered = false
                THEN sm.smv_quantity

            ELSE 0
        END
    ), 0)
    FROM stock_movement_lines sm
    WHERE sm.smv_product_id = :stockId
    """,
            nativeQuery = true)
    BigDecimal getAvailableStockByWarehouseList(
            @Param("stockId") UUID stockId,
            @Param("warehouseIds") List<UUID> warehouseIds
    );




    @Query(value = """
                SELECT COALESCE(SUM(
                    CASE
                        -- (IN)
                        WHEN  sm.smv_movement_type = 0  THEN sm.smv_quantity AND su.main_unit = true
                        WHEN  sm.smv_movement_type = 0  THEN sm.smv_quantity*su.coefficient AND su.main_unit = false
                        -- (OUT)
                        WHEN sm.smv_movement_type = 1 THEN -sm.smv_quantity AND su.main_unit = true
                        WHEN sm.smv_movement_type = 1 THEN -sm.smv_quantity*su.coefficient AND su.main_unit = false
                        ELSE 0
                    END
                ), 0)
                FROM stock_movement_lines sm
                LEFT JOIN stock_units su on su.id = sm.smv_stock_unit_id
                WHERE sm.smv_product_id = :stockId
            """, nativeQuery = true)
    BigDecimal getAvailableStockWithoutWarehouse(@Param("stockId") UUID stockId);

    @Query(value = """
                SELECT COALESCE(SUM(
                    CASE
                        -- (IN)
                        WHEN  sm.smv_movement_type = 0  THEN sm.smv_quantity AND su.main_unit = true
                        WHEN  sm.smv_movement_type = 0  THEN sm.smv_quantity*su.coefficient AND su.main_unit = false
                        -- (OUT)
                        WHEN sm.smv_movement_type = 1 THEN -sm.smv_quantity AND su.main_unit = true
                        WHEN sm.smv_movement_type = 1 THEN -sm.smv_quantity*su.coefficient AND su.main_unit = false
                        ELSE 0
                    END
                ), 0)
                FROM stock_movement_lines sm
                LEFT JOIN stock_units su on su.id = sm.smv_stock_unit_id
                     WHERE sm.smv_batch_id = :batchId
            """, nativeQuery = true)
    BigDecimal getAvailableBatchQuantity(@Param("batchId") UUID batchId);


    @Query(value = """
            SELECT COALESCE(SUM(
                CASE
                    -- (IN)
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 0 AND su.main_unit = true
                        THEN sm.smv_quantity
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 0 AND su.main_unit = false
                        THEN sm.smv_quantity*su.coefficient
                    -- (OUT)
                    WHEN sm.smv_from_warehouse_id = :warehouseId AND sm.smv_movement_type = 1 AND su.main_unit = true 
                        THEN -sm.smv_quantity
                    WHEN sm.smv_from_warehouse_id = :warehouseId AND sm.smv_movement_type = 1 AND su.main_unit = false 
                        THEN -sm.smv_quantity*su.coefficient
                    -- Transfer
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = true AND su.main_unit = true 
                        THEN sm.smv_quantity
                    WHEN sm.smv_to_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = true AND su.main_unit = false 
                        THEN sm.smv_quantity*su.coefficient
                    WHEN sm.smv_from_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND su.main_unit = true  
                        THEN -sm.smv_quantity
                    WHEN sm.smv_from_warehouse_id = :warehouseId AND sm.smv_movement_type = 2  AND su.main_unit = false 
                        THEN -sm.smv_quantity*su.coefficient
                    WHEN sm.smv_shipping_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = false AND su.main_unit = true  
                        THEN sm.smv_quantity
                    WHEN sm.smv_shipping_warehouse_id = :warehouseId AND sm.smv_movement_type = 2 AND sm.smv_shipping_delivered = false AND su.main_unit = false  
                        THEN sm.smv_quantity*su.coefficient
                    ELSE 0
                END
            ), 0)
            FROM stock_movement_lines sm
            LEFT JOIN stock_units su on su.id = sm.smv_stock_unit_id
            WHERE sm.smv_batch_id = :batchId
            """, nativeQuery = true)
    BigDecimal getAvailableStockBatchByWarehouse(@Param("batchId") UUID batchId,
                                                 @Param("warehouseId") UUID warehouseId);

}

