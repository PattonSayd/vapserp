package vasp.backend.dto.stock.serialNumber;

import lombok.Builder;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.serialNumber.SerialNumber;

import java.util.UUID;

@Builder
public record SerialNumberDto(
        UUID id,
        String serialNumber,
        NamedRef stock
) {

    public static SerialNumberDto fromEntity(SerialNumber entity) {
        return new SerialNumberDto(
                entity.getId(),
                entity.getSerial(),
                entity.getStock() != null ? new NamedRef(entity.getStock().getId(), entity.getStock().getName()) : null
        );
    }

    public static SerialNumber toEntity(SerialNumberDto dto) {
        SerialNumber entity = new SerialNumber();
        entity.setId(dto.id());
        entity.setSerial(dto.serialNumber());
        // Note: Stock entity should be set separately if needed
        return entity;
    }
}
