package vasp.backend.enums.movement;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum StockTransactionType {
    // Topdansatış: 0
    WHOLESALE,

    // Pərakəndə satış: 1
    RETAIL,

    // Xarici Ticarət: 2
    FOREIGN_TRADE,

    // Anbarlararası yerdəyişmə, transfer.: 3
    STOCK_TRANSFER,

    // İtkinin silinməsi: 4
    WASTAGE,

    // Sərfiyyat (İstehsalat və ya daxili istifadə üçün): 5
    CONSUMPTION,

    // Transfer (fərqli məqsədli yerdəyişmə): 6
    TRANSFER,

    // İstehsalat: 7
    PRODUCTION,

    // Sayım (inventarizasiya): 8
    INVENTORY_COUNT,

    // Dövrün əvvəlinə qalıq: 9
    STOCK_OPENING_BALANCE,

    // İdxal/İxrac: 10
    IMPORT_EXPORT
}
