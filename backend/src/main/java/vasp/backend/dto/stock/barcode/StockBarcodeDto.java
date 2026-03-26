package vasp.backend.dto.stock.barcode;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.enums.BarcodeTypes;

import java.util.UUID;

public record StockBarcodeDto(UUID id,
                              String barcode,
                              NamedRef stock,
                              NamedRef unit,
                              BarcodeTypes barcodeType,
                              AuditableDtoImpl auditable,
                              NamedRef size,
                              NamedRef color) {

    //Entity -> DTO
    public static StockBarcodeDto fromEntity(StockBarcode barcode) {
        return new StockBarcodeDto(barcode.getId(),
                barcode.getBarcode(),
                barcode.getStock() != null ?  new NamedRef(barcode.getStock().getId(),barcode.getStock().getName()) : null,
                barcode.getUnit() != null ? new NamedRef(barcode.getUnit().getId(),barcode.getUnit().getCode()) : null,
                barcode.getBarcodeType(),
                AuditableMapper.fromEntity(barcode),
                barcode.getSize() != null ? new NamedRef(barcode.getSize().getId(),barcode.getSize().getName()) : null,
                barcode.getColor() != null ? new NamedRef(barcode.getColor().getId(),barcode.getColor().getName()) : null
        );
    }


}
