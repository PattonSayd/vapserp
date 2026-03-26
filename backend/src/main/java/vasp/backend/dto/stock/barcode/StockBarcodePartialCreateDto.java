package vasp.backend.dto.stock.barcode;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.BarcodeTypes;

import java.util.UUID;

public record StockBarcodePartialCreateDto(@NotEmptyOrNull
                                           String barcode,
                                           BarcodeTypes barcodeType,
                                           UUID unitId,
                                           UUID colorId,
                                           UUID sizeId) {

    public static StockBarcode toEntity(StockBarcodePartialCreateDto barcodeCreateDto, Unit unit, Stock stock, Color color, Size size) {
            StockBarcode stockBarcode = new StockBarcode();
            stockBarcode.setUnit(unit);
            stockBarcode.setBarcode(barcodeCreateDto.barcode);
            stockBarcode.setBarcodeType(barcodeCreateDto.barcodeType());
            stockBarcode.setStock(stock);
            stockBarcode.setColor(color);
            stockBarcode.setSize(size);
            return stockBarcode;
    }
}





