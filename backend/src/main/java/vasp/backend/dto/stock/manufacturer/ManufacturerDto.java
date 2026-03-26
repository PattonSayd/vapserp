package vasp.backend.dto.stock.manufacturer;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.Manufacturer;

import java.util.UUID;

public record ManufacturerDto(UUID id, @NotEmptyOrNull String name,AuditableDtoImpl auditable) {
    public static ManufacturerDto fromEntity(Manufacturer entity) {
        return new ManufacturerDto(
                    entity.getId(),
                    entity.getName(),
                    AuditableMapper.fromEntity(entity)
        );
    }

    public static Manufacturer toEntity(String name) {
        Manufacturer manufacturer = new Manufacturer();
        manufacturer.setName(name);
        return manufacturer;
    }
}
