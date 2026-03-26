package vasp.backend.dto.stock.barcode;

import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.enums.BarcodeTypes;

import java.util.UUID;

@Builder
public record StockBarcodeCreateDto(
                                    @NotEmptyOrNull UUID stockId,
                                    @NotEmptyOrNull String barcode,
                                    @NotNull
                                    BarcodeTypes barcodeType,
                                    @NotEmptyOrNull
                                    UUID unitId,
                                    UUID colorId,
                                    UUID sizeId) {

    public static StockBarcode toEntity(UUID id, StockBarcodeCreateDto barcodeCreateDto, Unit unit, Stock stock) {
        StockBarcode stockBarcode = new StockBarcode();
        stockBarcode.setId(id);
        stockBarcode.setUnit(unit);
        stockBarcode.setBarcodeType(barcodeCreateDto.barcodeType());
        stockBarcode.setStock(stock);
        return stockBarcode;
    }

    public static StockBarcodeCreateDto fromEntity(StockBarcode entity) {
        return new StockBarcodeCreateDto(
                entity.getStock().getId(),
                entity.getBarcode(),
                entity.getBarcodeType(),
                entity.getUnit() != null ? entity.getUnit().getId() : null,
                entity.getColor() != null ? entity.getColor().getId() : null,
                entity.getSize() != null ? entity.getSize().getId() : null);
    }


}



