package vasp.backend.repositories.movement;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.dto.movement.summary.SizeBalanceDto;
import vasp.backend.dto.movement.summary.SizeQuantitySummaryDto;
import vasp.backend.entities.movement.SizeMovement;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Repository
public interface SizeMovementRepository extends JpaRepository<SizeMovement, UUID>, JpaSpecificationExecutor<SizeMovement> {

    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SizeQuantitySummaryDto(
                    sm.stock.id,
                    tw.id,
                    tw.name,
                    sm.size.id,
                    sm.size.name,
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true
                            THEN sm.quantity
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), CAST(0 as bigdecimal)),
            
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true
                            THEN sm.quantity
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), CAST(0 as bigdecimal)),
            
                    COALESCE(SUM(
                      CASE
                          WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true  
                            THEN sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true 
                                THEN -sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                          ELSE 0
                      END
                  ), CAST(0 as bigdecimal))
                )
                FROM SizeMovement sm  LEFT JOIN sm.toWarehouse tw
                WHERE sm.stock.id = :stockId
                GROUP BY sm.stock.id,
                         tw.id,
                         tw.name,
                         sm.size.id,
                         sm.size.name
            """)
    List<SizeQuantitySummaryDto> getQuantitySummary(@Param("stockId") UUID stockId);


    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SizeQuantitySummaryDto(
                    sm.stock.id,
                    :warehouseId,
                    wrsh.name,
                    sm.size.id,
                    sm.size.name,
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN  AND sm.stockMovementLine.unit.mainUnit = true
                            THEN sm.quantity
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN  AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), CAST(0 as bigdecimal)),
            
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true 
                            THEN sm.quantity 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), CAST(0 as bigdecimal)),
            
                    COALESCE(SUM(
                       CASE
                           WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true   
                                THEN sm.quantity
                           WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                           WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true  
                                THEN -sm.quantity
                           WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                           ELSE 0
                       END
                   ), CAST(0 as bigdecimal))
                )
                FROM SizeMovement sm
                LEFT JOIN Warehouse wrsh on wrsh.id = :warehouseId
                WHERE sm.stock.id = :stockId
                  AND sm.size.id = :sizeId
                  AND (
                        sm.toWarehouse.id = :warehouseId
                     OR sm.fromWarehouse.id = :warehouseId
                  )
                GROUP BY sm.stock.id, sm.size.id,wrsh.name,sm.size.name
            """)
    SizeQuantitySummaryDto getQuantityByWarehouseSummary(
            @Param("stockId") UUID stockId,
            @Param("warehouseId") UUID warehouseId,
            @Param("sizeId") UUID sizeId);


    @Query("""
                SELECT COALESCE(SUM(
                    CASE
                        WHEN sm.toWarehouse.id = :warehouseId AND sm.stockMovementLine.unit.mainUnit = true
                            THEN sm.quantity
                        WHEN sm.toWarehouse.id = :warehouseId AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity* sm.stockMovementLine.unit.coefficient
                        WHEN sm.fromWarehouse.id = :warehouseId AND sm.stockMovementLine.unit.mainUnit = true
                            THEN -sm.quantity
                        WHEN sm.fromWarehouse.id = :warehouseId AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN -sm.quantity* sm.stockMovementLine.unit.coefficient
                        ELSE 0
                    END
                ), 0)
                FROM SizeMovement sm
                WHERE sm.stock.id = :stockId
                  AND sm.size.id = :sizeId
                  AND (
                        sm.toWarehouse.id = :warehouseId
                     OR sm.fromWarehouse.id = :warehouseId
                  )
            """)
    BigDecimal getCountByWarehouse(
            @Param("stockId") UUID stockId,
            @Param("warehouseId") UUID warehouseId,
            @Param("sizeId") UUID sizeId);


    @Query("""
            SELECT COALESCE(SUM(
                CASE
                    WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true
                         THEN sm.quantity
                    WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false
                         THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true
                         THEN -sm.quantity
                    WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false
                         THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0
                END
            ), 0)
            FROM SizeMovement sm
            WHERE sm.stock.id = :stockId
                       AND sm.size.id = :sizeId
            """)
    BigDecimal getTotalCount(
            @Param("stockId") UUID stockId,
            @Param("sizeId") UUID sizeId);


    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SizeQuantitySummaryDto(
                    sm.stock.id,
                    tw.id,
                    tw.name,
                    sm.size.id,
                    sm.size.name,
                    SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true
                            THEN sm.quantity
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END),
            
                    SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true
                            THEN sm.quantity 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END),
            
                    SUM(
                        CASE
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true   
                                THEN sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true  
                                THEN -sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                        ELSE 0 END
                    )
                )
                FROM SizeMovement sm  LEFT JOIN sm.toWarehouse tw
                WHERE sm.stock.id = :stockId AND (
                        sm.toWarehouse.id = :warehouseId
                     OR sm.fromWarehouse.id = :warehouseId
                  )
                 GROUP BY sm.stock.id,
                         tw.id,
                         tw.name,
                         sm.size.id,
                         sm.size.name
            """)
    List<SizeQuantitySummaryDto> getSizeCountPerWarehouse(@Param("stockId") UUID stockId, @Param("warehouseId") UUID warehouseId);


    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SizeBalanceDto(
                    sz.id,
                    sz.name,
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true 
                            THEN sm.quantity 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), 0),
            
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true 
                            THEN sm.quantity 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), 0),
            
                    COALESCE(SUM(
                        CASE
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true  
                                THEN sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true 
                                THEN -sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                        ELSE 0 END ), 0)
                )
                FROM Size sz
                LEFT JOIN SizeGroupDetail sgd ON sgd.size.id = sz.id
                LEFT JOIN SizeMovement sm ON sm.size.id = sz.id
                    AND sm.stock.id = :stockId
                    AND (sm.toWarehouse.id = :warehouseId OR sm.fromWarehouse.id = :warehouseId)
                WHERE sgd.sizeGroup.id = :sizeGroupId
                GROUP BY sz.id, sz.name
                ORDER BY sz.name
            """)
    List<SizeBalanceDto> findSizeMovementsByStockAndWarehouseAndSizeGroup(UUID stockId, UUID warehouseId, UUID sizeGroupId);

    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SizeBalanceDto(
                    sz.id,
                    sz.name,
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true 
                            THEN sm.quantity 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), 0),
            
                    COALESCE(SUM(CASE 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true 
                            THEN sm.quantity 
                        WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                            THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                    ELSE 0 END), 0),
            
                    COALESCE(SUM(
                        CASE
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true   
                                THEN sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT  AND sm.stockMovementLine.unit.mainUnit = true  
                                THEN -sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                        ELSE 0 END), 0)
                )
                FROM Size sz
                LEFT JOIN SizeGroupDetail sgd ON sgd.size.id = sz.id
                LEFT JOIN SizeMovement sm ON sm.size.id = sz.id
                    AND sm.stock.id = :stockId
                WHERE sgd.sizeGroup.id = :sizeGroupId
                GROUP BY sz.id, sz.name
                ORDER BY sz.name
            """)
    List<SizeBalanceDto> findSizeMovementsByStockAndSizeGroup(UUID stockId, UUID sizeGroupId);
}
