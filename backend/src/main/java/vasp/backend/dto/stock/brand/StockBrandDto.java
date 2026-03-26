package vasp.backend.dto.stock.brand;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.StockBrand;

import java.util.UUID;

public record StockBrandDto(UUID id, String name, AuditableDtoImpl auditable) {

    /// Convert Entity to DTO
    public static StockBrandDto fromEntity(StockBrand brand) {
        return new StockBrandDto(brand.getId(), brand.getName(), AuditableMapper.fromEntity(brand));
    }

    /// Convert DTO to Entity
    public static StockBrand toEntity(StockBrandDto dto) {
        StockBrand brand = new StockBrand();
        brand.setId(dto.id());
        brand.setName(dto.name());
        return brand;
    }
}
