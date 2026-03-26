package vasp.backend.entities;

import jakarta.persistence.*;
import lombok.*;
import vasp.backend.enums.movement.AccountType;
import vasp.backend.enums.transaction.DocumentType;
import vasp.backend.enums.transaction.TransactionBusinessType;
import vasp.backend.enums.transaction.TransactionType;

import java.time.LocalDate;
import java.util.UUID;

@Entity
@Table(name = "account_transactions")
@Getter
@Setter
public class AccountTransaction extends BaseEntity{

    @Version
    @Column(name = "ats_version_number", nullable = false)
    private Integer versionNumber;

    @Column(name = "ats_transaction_group_code1")
    private UUID transactionGroupCode1; // FK -> MovementGroups

    @Column(name = "ats_transaction_group_code2")
    private UUID transactionGroupCode2; // FK -> MovementGroups

    @Column(name = "ats_transaction_group_code3")
    private UUID transactionGroupCode3; // FK -> MovementGroups

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "ats_transaction_type", nullable = false)
    private TransactionType transactionType;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "ats_business_type", nullable = false)
    private TransactionBusinessType businessType;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "ats_document_type", nullable = false)
    private DocumentType documentType;


    @Column(name = "ats_is_return", nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean isReturn;

    @Column(name = "ats_document_serial")
    private String documentSerial;

    @Column(name = "ats_document_number")
    private Long documentNumber;

    @Column(name = "ats_external_document_number")
    private String externalDocumentNumber;

    @Column(name = "ats_transaction_date", nullable = false)
    private LocalDate transactionDate;

    @Column(name = "ats_external_document_date")
    private LocalDate externalDocumentDate;

    @Column(name = "ats_line_number", nullable = false)
    private Integer lineNumber;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "ats_account_type", nullable = false)
    private AccountType accountType;

    @Column(name = "ats_account_id", nullable = false)
    private UUID accountId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ats_transaction_currency")
    private Currency transactionCurrency;

    @Column(name = "ats_transaction_currency_rate", nullable = false)
    private Double transactionCurrencyRate;

    @Column(name = "ats_quantity", nullable = false)
    private Double quantity = 1.0;

    @Column(name = "ats_unit_price")
    private Double unitPrice;

    @Column(name = "ats_sub_total")
    private Double subTotal;

    @Column(name = "ats_discount_amount")
    private Double discountAmount;

    @Column(name = "ats_promotion_amount")
    private Double promotionAmount;

    @Column(name = "ats_gift_amount")
    private Double giftAmount;

    @Column(name = "ats_vat_type_id")
    private Integer vatTypeId; // FK -> TaxTypes

    @Column(name = "ats_vat_amount")
    private Double vatAmount;


    @Column(name = "ats_excise_tax_type_id")
    private UUID exciseTaxTypeId; // FK -> TaxTypes

    @Column(name = "ats_excise_tax_amount")
    private Double exciseTaxAmount;

    @Column(name = "ats_road_tax_amount")
    private Double roadTaxAmount;

    @Column(name = "ats_omv_tax_type")
    private UUID omvTaxType; // FK -> TaxTypes

    @Column(name = "ats_omv_tax_amount")
    private Double omvTaxAmount;

    @Column(name = "ats_net_amount")
    private Double netAmount;

    @Column(name = "ats_description")
    private String description;

    @Column(name = "ats_due_date")
    private LocalDate dueDate;

    @Column(name = "ats_cost_center_id")
    private UUID costCenterId; // FK -> ResponsibilityCenters

    @Column(name = "ats_project_id")
    private UUID projectId;    // FK -> Projects

    @Column(name = "ats_sales_person_id")
    private UUID salesPersonId; // FK -> SalesPersons

    @Column(name = "ats_receipt_number")
    private Long receiptNumber;

    @Column(name = "ats_shift_id")
    private UUID shiftId; // FK -> Shifts

    @Column(name = "ats_export_import_id")
    private UUID exportImportId; // FK -> ExportImport

    @Column(name = "ats_return_request_id")
    private UUID returnRequestId; // FK -> ReturnRequests

    @Column(name = "ats_purchase_request_id")
    private UUID purchaseRequestId; // FK -> PurchaseRequests

}
