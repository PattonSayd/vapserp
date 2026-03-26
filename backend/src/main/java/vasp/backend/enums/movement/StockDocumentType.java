package vasp.backend.enums.movement;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum StockDocumentType {
    // Anbara mal mədaxili sənədi: 0
    WAREHOUSE_ENTRY_VOUCHER,

    // Anbardan mal çıxışı sənədi: 1
    WAREHOUSE_EXIT_VOUCHER,

    // Anbarlararası göndərmə sənədi (göndərmə əmri): 2
    INTER_WAREHOUSE_DISPATCH_VOUCHER,

    // Anbarlararası nəqliyyat/daşınma sənədi: 3
    INTER_WAREHOUSE_SHIPMENT_VOUCHER,

    // Eyni anbar daxilində malın yerini/statusunu dəyişdirmə sənədi: 4
    STOCK_ADJUSTMENT_VOUCHER,

    // Malın anbara daxil olduğunu təsdiq edən qaimə: 5
    GOODS_RECEIPT_NOTE,

    // Malın anbardan çıxdığını təsdiq edən qaimə: 6
    GOODS_DISPATCH_NOTE,

    // Malın anbara daxil olduğunu təsdiq edən faktura: 7
    PURCHASE_INVOICE,

    // Malın anbardan çıxdığını təsdiq edən faktura: 8
    SALE_INVOICE
}
