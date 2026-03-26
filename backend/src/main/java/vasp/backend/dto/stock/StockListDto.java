package vasp.backend.dto.stock;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.barcode.StockBarcode;

import java.util.UUID;
import java.util.stream.Collectors;

@JsonFilter("PRODUCT_DEFINITION_CARD")
public record StockListDto(
        UUID id,
        String name,
        String code,
        String shortName,
        String foreignName,
        NamedRef mainGroup,      // → mainGroup.id, mainGroup.name
        NamedRef subGroup,       // → subGroup.id, subGroup.name
        NamedRef manufacturer,   // → manufacturer.id, manufacturer.name
        NamedRef category,   // → manufacturer.id, manufacturer.name
        NamedRef colorGroup,   // → manufacturer.id, manufacturer.name
        NamedRef sizeGroup,   // → manufacturer.id, manufacturer.name
        NamedRef brand,   // → manufacturer.id, manufacturer.name
        String typeName,
        String barcodes,
        AuditableDtoImpl auditable



) {
    public static StockListDto fromEntity(Stock stc) {
        return new StockListDto(
                stc.getId(),
                stc.getName(),
                stc.getCode(),
                stc.getShortName(),
                stc.getForeignName(),
                stc.getMainGroup() != null ? new NamedRef(stc.getMainGroup().getId(), stc.getMainGroup().getName()) : null,
                stc.getSubGroup()  != null ? new NamedRef(stc.getSubGroup().getId(),  stc.getSubGroup().getName())  : null,
                stc.getManufacturer()   != null ? new NamedRef(stc.getManufacturer().getId(),   stc.getManufacturer().getName())   : null,
                stc.getCategory()   != null ? new NamedRef(stc.getCategory().getId(),   stc.getCategory().getName())   : null,
                stc.getColorGroup()   != null ? new NamedRef(stc.getColorGroup().getId(),   stc.getColorGroup().getName())   : null,
                stc.getSizeGroup()   != null ? new NamedRef(stc.getSizeGroup().getId(),   stc.getSizeGroup().getName())   : null,
                stc.getBrand()   != null ? new NamedRef(stc.getBrand().getId(),   stc.getBrand().getName())   : null,
                stc.getType().name(),
                stc.getBarcodes() != null
                        ? stc.getBarcodes()
                        .stream()
                        .map(StockBarcode::getBarcode)
                        .filter(b -> b != null && !b.isBlank())
                        .collect(Collectors.joining(";"))
                        : "",
                AuditableMapper.fromEntity(stc)
            );
    }
}
