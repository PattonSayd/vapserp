package vasp.backend.enums.transaction;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum TransactionType {
    // Topdansatış Qaiməsi: 0
    WHOLESALE_INVOICE,

    // Pərakəndə Satış Qaiməsi: 1
    RETAIL_INVOICE,

    // Nəğd: 2
    CASH,

    // Borc/Mədaxil qəbzi kimi ümumi təyinatlı sənədlər üçün.: 3
    VOUCHER,

    // Xidmət Qaiməsi: 4
    SERVICE_INVOICE,

    // Məzənnə Fərqi Qaiməsi: 5
    EXCHANGE_RATE_DIFFERENCE_INVOICE,

    // Xarici Ticarət Qaiməsi: 6
    FOREIGN_TRADE_INVOICE,

    // Əsas Vəsait Qaiməsi: 7
    FIXED_ASSET_INVOICE,

    // Dəyər Fərqi Qaiməsi: 8
    VALUATION_DIFFERENCE_INVOICE,

    // Qalıqların köçürülməsi (Dövrün əvvəlinə qalıq): 9
    OPENING_BALANCE,

    // Müştəri Kredit Kartı: 10
    CUSTOMER_CREDIT_CARD,

    // Şirkət Kredit Kartı: 11
    COMPANY_CREDIT_CARD,

    // İdxal Məsrəf Qaiməsi: 12
    IMPORT_EXPENSE_INVOICE,

    // İdxal-İxrac Qaiməsi: 13
    IMPORT_EXPORT_INVOICE,

    // Avans Qəbzi: 14
    ADVANCE_PAYMENT_RECEIPT
}