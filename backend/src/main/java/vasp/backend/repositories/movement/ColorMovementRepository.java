package vasp.backend.repositories.movement;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.dto.movement.summary.ColorBalanceDto;
import vasp.backend.dto.movement.summary.ColorQuantitySummaryDto;
import vasp.backend.entities.movement.ColorMovement;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Repository
public interface ColorMovementRepository extends JpaRepository<ColorMovement, UUID>, JpaSpecificationExecutor<ColorMovement> {

    @Query("""
                SELECT new vasp.backend.dto.movement.summary.ColorQuantitySummaryDto(
                    cm.stock.id,
                    tw.id,
                    tw.name,
                    cm.color.id,
                    cm.color.name,
                    COALESCE(SUM(
                    CASE 
                        WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = true
                            THEN cm.quantity
                        WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = false
                            THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                        ELSE 0 
                    END),CAST(0 as bigdecimal)),
            
                      COALESCE(SUM(
                      CASE 
                          WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = true
                              THEN cm.quantity
                          WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = false
                              THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                        ELSE 0 
                      END), CAST(0 as bigdecimal)),
            
                      COALESCE(SUM(
                          CASE
                              WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = true  
                                    THEN cm.quantity
                              WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = false  
                                    THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                              WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = true 
                                  THEN -cm.quantity
                              WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = false 
                                    THEN -cm.quantity * cm.stockMovementLine.unit.coefficient
                              ELSE 0
                          END), CAST(0 as bigdecimal))
                )
                FROM ColorMovement cm  LEFT JOIN cm.toWarehouse tw
                WHERE cm.stock.id = :stockId
                GROUP BY cm.stock.id,
                         tw.id,
                         tw.name,
                         cm.color.id,
                         cm.color.name
            """)
    List<ColorQuantitySummaryDto> getQuantitySummary(@Param("stockId") UUID stockId);


    @Query("""
                SELECT new vasp.backend.dto.movement.summary.ColorQuantitySummaryDto(
                    cm.stock.id,
                    :warehouseId,
                    wrsh.name,
                    cm.color.id,
                    cm.color.name,
            
                    COALESCE(SUM(
                        CASE
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN
                                 AND cm.stockMovementLine.unit.mainUnit = true
                                THEN cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN
                                 AND cm.stockMovementLine.unit.mainUnit = false
                                THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                            ELSE 0
                        END
                    ), 0),
            
                    COALESCE(SUM(
                        CASE
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT
                                 AND cm.stockMovementLine.unit.mainUnit = true
                                THEN cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT
                                 AND cm.stockMovementLine.unit.mainUnit = false
                                THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                            ELSE 0
                        END
                    ), 0),
            
                    COALESCE(SUM(
                        CASE
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN
                                 AND cm.stockMovementLine.unit.mainUnit = true
                                THEN cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN
                                 AND cm.stockMovementLine.unit.mainUnit = false
                                THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT
                                 AND cm.stockMovementLine.unit.mainUnit = true
                                THEN -cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT
                                 AND cm.stockMovementLine.unit.mainUnit = false
                                THEN -cm.quantity * cm.stockMovementLine.unit.coefficient
                            ELSE 0
                        END
                    ), 0)
                )
                FROM ColorMovement cm
                LEFT JOIN Warehouse wrsh ON wrsh.id = :warehouseId
                WHERE cm.stock.id = :stockId
                  AND cm.color.id = :colorId
                  AND (
                        cm.toWarehouse.id = :warehouseId OR
                        cm.fromWarehouse.id = :warehouseId
                  )
                GROUP BY cm.stock.id, cm.color.id, wrsh.name, cm.color.name
            """)
    ColorQuantitySummaryDto getQuantityByWarehouseSummary(
            @Param("stockId") UUID stockId,
            @Param("warehouseId") UUID warehouseId,
            @Param("colorId") UUID colorId);


    @Query("""
                 SELECT COALESCE(SUM(
                     CASE
                         WHEN cm.toWarehouse.id = :warehouseId AND cm.stockMovementLine.unit.mainUnit = true
                             THEN cm.quantity
                         WHEN cm.toWarehouse.id = :warehouseId AND cm.stockMovementLine.unit.mainUnit = false
                             THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                         WHEN cm.fromWarehouse.id = :warehouseId AND cm.stockMovementLine.unit.mainUnit = true
                              THEN -cm.quantity
                         WHEN cm.fromWarehouse.id = :warehouseId AND cm.stockMovementLine.unit.mainUnit = false
                              THEN -cm.quantity * cm.stockMovementLine.unit.coefficient
                         ELSE 0
                     END
                 ), 0)
                 FROM ColorMovement cm
                 WHERE cm.stock.id = :stockId
                   AND cm.color.id = :colorId
                   AND (
                         cm.toWarehouse.id = :warehouseId
                      OR cm.fromWarehouse.id = :warehouseId
                   )
            """)
    BigDecimal getCountByWarehouse(
            @Param("stockId") UUID stockId,
            @Param("warehouseId") UUID warehouseId,
            @Param("colorId") UUID colorId);


    @Query("""
                SELECT COALESCE(SUM(
                    CASE
                        WHEN  cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = true
                            THEN cm.quantity
                        WHEN  cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = false
                            THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                        WHEN  cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = true
                            THEN -cm.quantity 
                        WHEN  cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = false
                            THEN -cm.quantity * cm.stockMovementLine.unit.coefficient
                        ELSE 0
                    END
                ), 0)
                FROM ColorMovement cm
                WHERE cm.stock.id = :stockId
                  AND cm.color.id = :colorId
            
            """)
    BigDecimal getTotalCount(
            @Param("stockId") UUID stockId,
            @Param("colorId") UUID colorId);


    @Query("""
                SELECT new vasp.backend.dto.movement.summary.ColorQuantitySummaryDto(
                    cm.stock.id,
                    tw.id,
                    tw.name,
                    cm.color.id,
                    cm.color.name,
                    SUM(CASE 
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = true  
                                THEN cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = false  
                                THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                            ELSE 0 
                        END),
            
                    SUM(CASE 
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = true  
                                THEN cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = false  
                                THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                            ELSE 0 
                        END),
            
                    SUM(
                        CASE
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = true  
                                THEN cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.IN AND cm.stockMovementLine.unit.mainUnit = false  
                                THEN cm.quantity * cm.stockMovementLine.unit.coefficient
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = true 
                                THEN -cm.quantity
                            WHEN cm.type = vasp.backend.enums.movement.MovementType.OUT AND cm.stockMovementLine.unit.mainUnit = false 
                                THEN -cm.quantity * cm.stockMovementLine.unit.coefficient
                            ELSE 0
                        END
                    )
                )
                FROM ColorMovement cm  LEFT JOIN cm.toWarehouse tw
                WHERE cm.stock.id = :stockId AND (
                        cm.toWarehouse.id = :warehouseId
                     OR cm.fromWarehouse.id = :warehouseId
                  )
                 GROUP BY cm.stock.id,
                         tw.id,
                         tw.name,
                         cm.color.id,
                         cm.color.name
            """)
    List<ColorQuantitySummaryDto> getColorCountPerWarehouse(@Param("stockId") UUID stockId, @Param("warehouseId") UUID warehouseId);


    @Query("""
                SELECT new vasp.backend.dto.movement.summary.ColorBalanceDto(
                    sz.id,
                    sz.name,
                    COALESCE(SUM(CASE 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true   
                                        THEN sm.quantity 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false   
                                        THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                                    ELSE 0 
                                END), 0),
            
                    COALESCE(SUM(CASE 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true    
                                        THEN sm.quantity 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false    
                                        THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                                    ELSE 0 
                                END), 0),
            
                    COALESCE(SUM(
                        CASE
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true   
                                THEN sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false   
                                THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT  AND sm.stockMovementLine.unit.mainUnit = true 
                                THEN -sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT  AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                            ELSE 0
                        END
                    ), 0)
                )
                FROM Color sz
                LEFT JOIN ColorGroupDetail sgd ON sgd.color.id = sz.id
                LEFT JOIN ColorMovement sm ON sm.color.id = sz.id
                    AND sm.stock.id = :stockId
                    AND (sm.toWarehouse.id = :warehouseId OR sm.fromWarehouse.id = :warehouseId)
                WHERE sgd.colorGroup.id = :colorGroupId
                GROUP BY sz.id, sz.name
                ORDER BY sz.name
            """)
    List<ColorBalanceDto> findColorMovementsByStockAndWarehouseAndColorGroup(UUID stockId, UUID warehouseId, UUID colorGroupId);

    @Query("""
                SELECT new vasp.backend.dto.movement.summary.ColorBalanceDto(
                    sz.id,
                    sz.name,
                    COALESCE(SUM(CASE 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true   
                                        THEN sm.quantity 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false   
                                        THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                                    ELSE 0 
                                 END), 0),
            
                    COALESCE(SUM(CASE 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = true    
                                        THEN sm.quantity 
                                    WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT AND sm.stockMovementLine.unit.mainUnit = false    
                                        THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                                    ELSE 0 
                                  END), 0),
            
                    COALESCE(SUM(
                        CASE
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = true    
                                THEN sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.IN AND sm.stockMovementLine.unit.mainUnit = false   
                                THEN sm.quantity * sm.stockMovementLine.unit.coefficient
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT  AND sm.stockMovementLine.unit.mainUnit = true 
                                THEN -sm.quantity
                            WHEN sm.type = vasp.backend.enums.movement.MovementType.OUT  AND sm.stockMovementLine.unit.mainUnit = false 
                                THEN -sm.quantity * sm.stockMovementLine.unit.coefficient
                            ELSE 0
                        END
                    ), 0)
                )
                FROM Color sz
                LEFT JOIN ColorGroupDetail sgd ON sgd.color.id = sz.id
                LEFT JOIN ColorMovement sm ON sm.color.id = sz.id
                    AND sm.stock.id = :stockId
                WHERE sgd.colorGroup.id = :colorGroupId
                GROUP BY sz.id, sz.name
                ORDER BY sz.name
            """)
    List<ColorBalanceDto> findColorMovementsByStockAndColorGroup(UUID stockId, UUID colorGroupId);


}
