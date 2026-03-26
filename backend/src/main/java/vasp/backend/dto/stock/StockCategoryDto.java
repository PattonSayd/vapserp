package vasp.backend.dto.stock;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.StockCategory;

import java.util.UUID;

public record StockCategoryDto(UUID id,String name, AuditableDtoImpl auditable) {

    public static StockCategoryDto fromEntity(vasp.backend.entities.stock.StockCategory stockCategory) {
        if (stockCategory == null) {
            return null;
        }
        return new StockCategoryDto(
                stockCategory.getId(),
                stockCategory.getName(),
                AuditableMapper.fromEntity(stockCategory)
        );
    }

    public static StockCategory toEntity(StockCategoryDto stockCategoryDto) {
        if (stockCategoryDto == null) {
            return null;
        }
        StockCategory stockCategory = new StockCategory();
        stockCategory.setId(stockCategoryDto.id());
        stockCategory.setName(stockCategoryDto.name());
        return stockCategory;
    }


}
