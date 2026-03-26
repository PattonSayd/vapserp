package vasp.backend.repositories.movement;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto;
import vasp.backend.entities.movement.SerialNumberMovement;
import vasp.backend.entities.stock.serialNumber.SerialNumber;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Repository
public interface SerialNumberMovementRepository extends JpaRepository<SerialNumberMovement, UUID>, JpaSpecificationExecutor<SerialNumber> {


    boolean existsBySerialNumber_Id(UUID serialNumberId);


    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto(
                    snm.stock.id,
                    tw.id,
                    tw.name,
                    snm.serialNumber.id,
                    snm.serialNumber.serial,
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity ELSE 0 END),
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN snm.quantity ELSE 0 END),
                    SUM(
                        CASE
                            WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity
                            WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN (-1 * snm.quantity)
                            ELSE 0
                        END
                    )
                )
                FROM SerialNumberMovement snm  LEFT JOIN snm.toWarehouse tw
                WHERE snm.stock.id = :stockId
                GROUP BY snm.stock.id,
                         tw.id,
                         tw.name,
                         snm.serialNumber.id,
                         snm.serialNumber.serial
            """)
    List<SerialNumberQuantitySummaryDto> getQuantitySummary(@Param("stockId") UUID stockId);

    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto(
                    snm.stock.id,
                    :warehouseId,
                    wrsh.name,
                    snm.serialNumber.id,
                    snm.serialNumber.serial,
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity ELSE 0 END),
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN snm.quantity ELSE 0 END),
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity
                             WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN (-1 * snm.quantity) ELSE 0 END)
                )
                FROM SerialNumberMovement snm
                LEFT JOIN Warehouse wrsh on wrsh.id = :warehouseId
                WHERE snm.stock.id = :stockId
                  AND (
                        snm.toWarehouse.id = :warehouseId
                     OR snm.fromWarehouse.id = :warehouseId
                  )
                GROUP BY snm.stock.id, snm.serialNumber.id,wrsh.name,snm.serialNumber.serial
            """)
    List<SerialNumberQuantitySummaryDto> getQuantityByWarehouseSummary(
            @Param("stockId") UUID stockId,
            @Param("warehouseId") UUID warehouseId);

    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto(
                    snm.stock.id,
                    null,
                    null,
                    snm.serialNumber.id,
                    snm.serialNumber.serial,
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity ELSE 0 END),
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN snm.quantity ELSE 0 END),
                    SUM(
                        CASE
                            WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity
                            WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN (-1 * snm.quantity)
                            ELSE 0
                        END
                    )
                )
                FROM SerialNumberMovement snm
                WHERE snm.stock.id = :stockId
                  AND snm.serialNumber.serial = :serialNumber
                GROUP BY snm.stock.id,
                         snm.serialNumber.id,
                         snm.serialNumber.serial
            """)
    SerialNumberQuantitySummaryDto getQuantityByStockIdAndSerialNumber(UUID stockId, String serialNumber);

    @Query("""
                SELECT new vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto(
                    snm.stock.id,
                    wrsh.id,
                    wrsh.name,
                    snm.serialNumber.id,
                    snm.serialNumber.serial,
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity ELSE 0 END),
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN snm.quantity ELSE 0 END),
                    SUM(CASE WHEN snm.type = vasp.backend.enums.movement.MovementType.IN THEN snm.quantity
                             WHEN snm.type = vasp.backend.enums.movement.MovementType.OUT THEN -snm.quantity ELSE 0 END)
                )
                FROM SerialNumberMovement snm
                LEFT JOIN Warehouse wrsh ON wrsh.id = snm.toWarehouse.id OR wrsh.id = snm.fromWarehouse.id
                WHERE snm.serialNumber.serial = :serialNumber
                GROUP BY snm.stock.id, wrsh.id, wrsh.name, snm.serialNumber.id, snm.serialNumber.serial
            """)
    List<SerialNumberQuantitySummaryDto> getSerialNumberQuantity(String serialNumber);

    @Query("""
                SELECT COALESCE(
                    SUM(
                        CASE
                            WHEN sm.toWarehouse.id = :warehouseId THEN sm.quantity
                            WHEN sm.fromWarehouse.id = :warehouseId THEN -sm.quantity
                            ELSE 0
                        END
                    ), 0
                )
                FROM SerialNumberMovement sm
                WHERE sm.serialNumber.serial = :serialNumber
                  AND (sm.toWarehouse.id = :warehouseId OR sm.fromWarehouse.id = :warehouseId)
            """)
    BigDecimal getSerialNumberQuantityWithWarehouse(String serialNumber, UUID warehouseId);
}
