package vasp.backend.dto.warehouse;

import com.fasterxml.jackson.annotation.JsonFilter;
import jakarta.annotation.Nullable;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.WarehouseEnum;
import vasp.backend.enums.WarehouseType;

import java.math.BigDecimal;
import java.util.UUID;

@JsonFilter("WAREHOUSE_DEFINITION_CARD")
public record WarehouseDto(
                           @Nullable
                           UUID id,
                           String name,
                           WarehouseType type,
                           @Nullable
                           NamedRef responsibilityCenter,
                           String telNumber,
                           String address,
                           String longitude,
                           String latitude,
                           BigDecimal totalArea,
                           BigDecimal totalVolume,
                           @Nullable
                           WarehouseEnum warehouseEnum,
                           AuditableDtoImpl auditable) {

    /// Entity-> Dto
    public static WarehouseDto fromEntity(Warehouse wh){
        return new WarehouseDto(wh.getId(),
                               wh.getName(),
                               wh.getType(),
                               wh.getResponsibilityCenter() != null ? new NamedRef(wh.getResponsibilityCenter().getId(),wh.getResponsibilityCenter().getName()) :null,
                               wh.getTelNumber(),
                               wh.getAddress(),
                               wh.getLongitude(),
                               wh.getLatitude(),
                               wh.getTotalArea(),
                               wh.getTotalVolume(),
                               wh.getWarehouseEnum(),
                               AuditableMapper.fromEntity(wh));
    }
}
