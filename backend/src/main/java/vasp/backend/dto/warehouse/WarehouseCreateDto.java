package vasp.backend.dto.warehouse;

import com.fasterxml.jackson.annotation.JsonFilter;
import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.WarehouseEnum;
import vasp.backend.enums.WarehouseType;

import java.math.BigDecimal;
import java.util.UUID;

@JsonFilter("WAREHOUSE_DEFINITION_CARD")
public record WarehouseCreateDto(
        @NotEmptyOrNull
        String name,
        @NotNull
        WarehouseType type,
        UUID responsibilityCenterId,
        String telNumber,
        String address,
        String longitude,
        String latitude,
        @OnlyPositiveNumber
        BigDecimal totalArea,
        @OnlyPositiveNumber
        BigDecimal totalVolume,
        @NotNull
        WarehouseEnum warehouseEnum) {

    public static WarehouseCreateDto fromEntity(Warehouse wh){
        return new WarehouseCreateDto(wh.getName(),
                               wh.getType() ,
                               wh.getResponsibilityCenter() != null ? wh.getResponsibilityCenter().getId() : null,
                               wh.getTelNumber(),
                               wh.getAddress(),
                               wh.getLongitude(),
                               wh.getLatitude(),
                               wh.getTotalArea(),
                               wh.getTotalVolume(),
                               wh.getWarehouseEnum());
    }

    public static Warehouse toEntity(WarehouseCreateDto dto){
         Warehouse wh = new Warehouse();
         wh.setName(dto.name);
         wh.setType(dto.type);
         wh.setTelNumber(dto.telNumber);
         wh.setAddress(dto.address);
         wh.setLongitude(dto.longitude);
         wh.setLatitude(dto.latitude);
         wh.setTotalArea(dto.totalArea);
         wh.setTotalVolume(dto.totalVolume);
         wh.setWarehouseEnum(dto.warehouseEnum);
         return wh;
    }
}
