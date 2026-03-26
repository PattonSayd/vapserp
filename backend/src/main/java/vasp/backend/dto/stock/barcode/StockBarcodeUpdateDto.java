package vasp.backend.dto.stock.barcode;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.enums.BarcodeTypes;

import java.util.UUID;

public record StockBarcodeUpdateDto(
                @Schema(type = "UUID", description = "id")
                JsonNullable<UUID> id,
                @Schema(type = "string", description = "priceTypeId")
                JsonNullable<String> barcode,
                @Schema(type = "number", description = "barcodeType")
                JsonNullable<BarcodeTypes> barcodeType,
                @Schema(type = "UUID", description = "unitId")
                JsonNullable<UUID> unitId,
                @Schema(type = "UUID", description = "colorId")
                JsonNullable<UUID> colorId,
                @Schema(type = "UUID", description = "sizeId")
                JsonNullable<UUID> sizeId) {


}



