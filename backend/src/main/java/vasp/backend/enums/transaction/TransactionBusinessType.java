package vasp.backend.enums.transaction;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum TransactionBusinessType {
    DEBIT, CREDIT
}
