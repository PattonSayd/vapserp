package vasp.backend.enums.movement;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum AccountType {
    // Müştəri və təchizatçı hesablarını əhatə edən ticari hesab.: 0
    TRADE_ACCOUNT,

    // Bank: 1
    BANK,

    // CHCinsNo: 2
    // Xidmət
    SERVICE,

    // Kassa: 3
    CASH,

    // Məsrəf: 4
    EXPENSE,

    // Əsas mühasibat hesabları: 5
    GENERAL_LEDGER_ACCOUNT,

    // Personal: 6
    PERSONNEL,

    // Əsas Vəsait: 7
    FIXED_ASSET,

    // İdxal: 8
    IMPORT
}
