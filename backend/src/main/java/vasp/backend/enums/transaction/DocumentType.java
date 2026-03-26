package vasp.backend.enums.transaction;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum DocumentType {
    PURCHASE_INVOICE,          // ALIS FAKTURASI 0
    SALE_INVOICE               // SATIS FAKTURASI 1
}
