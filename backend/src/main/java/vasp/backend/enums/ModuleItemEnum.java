package vasp.backend.enums;

import java.lang.reflect.Field;
import java.lang.reflect.RecordComponent;
import java.util.Arrays;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * Enum representing different module items in the system.
 */
public enum ModuleItemEnum implements IModule {

    //Module Items
    PRODUCT_DEFINITION_CARD("Products", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    COLOR_DEFINITION_CARD("Colors", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    COLOR_GROUP_DEFINITION_CARD("Colors Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    COLOR_GROUP_DETAILS_CARD("Colors Group Details", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    UNIT_DEFINITION_CARD("Units", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SIZE_DEFINITION_CARD("Sizes", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SIZE_GROUP_CARD("Sizes Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SIZE_GROUP_DETAIL_CARD("Sizes Group Details", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    PRICE_LIST_DEFINITION_CARD("Price Lists", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    PRICE_DEFINITION_CARD("Prices", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    BARCODE_DEFINITION_CARD("Barcodes", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    WAREHOUSE_DEFINITION_CARD("Warehouses", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    MAIN_GROUP_DEFINITION_CARD("Products Main Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SUB_GROUP_DEFINITION_CARD("Products Sub Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    CATEGORY_DEFINITION_CARD("Categories", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    BRAND_MODEL_DEFINITION_CARD("Brand-Models", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    MANUFACTURER_DEFINITION_CARD("Manufacturers", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SHELF_DEFINITION_CARD("Shelves", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    TRANSFER_ENTRY_WAREHOUSE_DOCUMENT("Opening Stock Receipt", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    COUNT_ENTRY_WAREHOUSE_DOCUMENT("Stock Count Entry", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    TRANSFER_EXIT_WAREHOUSE_DOCUMENT("Opening Stock Issue", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    COUNT_EXIT_WAREHOUSE_DOCUMENT("Stock Count Adjustment", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    CONSUMABLE_EXIT_WAREHOUSE_DOCUMENT("Material Consumption Issue", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    INTER_WAREHOUSE_TRANSFER_DOCUMENT("Inter-Warehouse Transfer Note", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    INTER_WAREHOUSE_SHIPPING_DOCUMENT("Inter-Warehouse Transport Note", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    INTER_WAREHOUSE_ORDER_DOCUMENT("Inter-Warehouse Transfer Order", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    PRODUCT_TRANSFER_SLIP("Stock Transfer Voucher", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    COUNTING_RESULTS_SLIP("Stock Count Result Entry", ModuleType.DOCUMENT, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    CUSTOMER_DEFINITION_CARD("Business Partners", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    CUSTOMS_DEFINITION_CARD("Customs definition card", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    CUSTOMER_MAIN_GROUP_DEFINITION_CARD("Business Partners Main Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    CUSTOMER_SUB_GROUP_DEFINITION_CARD("Business Partners Sub Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    ADDRESS_DEFINITION_CARD("Addresses", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    AREA_DEFINITION_CARD("Areas", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    STORE_BRANCH_DEFINITION_CARD("Branches", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    RESPONSIBILITY_CENTER_DEFINITION_CARD("Responsibility Centers", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT, ModuleEnum.SERVICE_EXPENSE_MANAGEMENT, ModuleEnum.FINANCIAL_MANAGEMENT), null),
    PROJECT_DEFINITION_CARD("Projects", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT, ModuleEnum.SERVICE_EXPENSE_MANAGEMENT, ModuleEnum.FINANCIAL_MANAGEMENT), null),
    //SALES_MANAGER_DEFINITION_CARD("Sales Manager Definition Card", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    RECEIVED_ORDER("Sale Order", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    SALE_WAYBILL("Sale Delivery Note", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    SALE_INVOICE("Sale Invoice", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    SALE_OFFER("Sale Offer", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    SALES_RETURN_REQUEST("Sale Return Request", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    CONDITION_OF_SALE("Sale Condition", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    SALE_RETURN_WAYBILL("Sale Return Delivery Note", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    SALE_RETURN_INVOICE("Sale Return Invoice", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    PRICE_CHANGE_VOUCHER("Price Change Voucher", ModuleType.DOCUMENT, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    GIVEN_ORDER("Purchase Order", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_WAYBILL("Purchase Receipt Note", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_INVOICE("Purchase Invoice", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_REQUEST("Purchase Request", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_OFFER("Purchase Offer", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_RETURN_REQUEST("Purchase Return Request", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    CONDITION_OF_PURCHASE("Purchase Condition", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_RETURN_WAYBILL("Purchase Return Delivery Note", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_RETURN_INVOICE("Purchase Return Invoice", ModuleType.DOCUMENT, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    CASH_REGISTER_DEFINITION_CARD("Cash Accounts", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    BANK_DEFINITION_CARD("Bank Accounts", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    FIXED_ASSETS_DEFINITION_CARD("Fixed Assets", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    CASH_INCOME("Cash Receipt Voucher", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    CASH_PAYMENT("Cash Payment Voucher", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    INCOMING_BANK_TRANSFER("Incoming Bank Transfer", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    OUTGOING_BANK_TRANSFER("Outgoing Bank Transfer", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    ACCOUNT_OPENING_SLIP("Account Opening Voucher", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    DEBIT_NOTE("Debit Note", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    CREDIT_NOTE("Credit Note", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    GENERAL_PURPOSE_TRANSFER_SLIP("General Transfer Voucher", ModuleType.DOCUMENT, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    SERVICE_DEFINITION_CARD("Services", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    SERVICE_MAIN_GROUP_CARD("Services Main Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    SERVICE_SUB_GROUP_CARD("Services Sub Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    EXPENSE_DEFINITION_CARD("Expenses", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    EXPENSE_MAIN_GROUP_CARD("Expenses Main Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    MOVEMENT_GROUP_CARD("Movement  Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    EXPENSE_SUB_GROUP_CARD("Expenses Sub Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    SERVICE_RECIPE("Service Recipe", ModuleType.DOCUMENT, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    SERVICE_SALES_CONTRACT("Service Sales Contract", ModuleType.DOCUMENT, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    SERVICE_PURCHASE_CONTRACT("Service Purchase Contract", ModuleType.DOCUMENT, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    STOCK_MOVEMENT_LEDGER("Stock Movement Ledger", ModuleType.LEDGER, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    STOCK_COUNT_RESULTS_LEDGER("Stock Count Results Ledger", ModuleType.LEDGER, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SERIAL_NUMBER_MOVEMENT_LEDGER("Serial Number Movement Ledger", ModuleType.LEDGER, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SERIAL_NUMBER_DEFINITION_CARD("Serial Number Definition Card", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    COLOR_MOVEMENT_LEDGER("Color Movement Ledger", ModuleType.LEDGER, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    SIZE_MOVEMENT_LEDGER("Size Movement Ledger", ModuleType.LEDGER, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    BATCH_MOVEMENT_LEDGER("Batch Movement Ledger", ModuleType.LEDGER, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    GENERAL_STOCK_MOVEMENT_LEDGER("General Stock Movement Ledger", ModuleType.LEDGER, List.of(ModuleEnum.STOCK_MANAGEMENT), null),
    CUSTOMER_TRANSACTION_LEDGER("Business Partners Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    GENERAL_CUSTOMER_TRANSACTION_LEDGER("General Account Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    RECEIVED_ORDER_LEDGER("Sale Order Ledger", ModuleType.LEDGER, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    CUSTOMER_SALE_CONDITION_LEDGER("Sale Condition Ledger", ModuleType.LEDGER, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    SALE_OFFER_LEDGER("Sale Offer Ledger", ModuleType.LEDGER, List.of(ModuleEnum.SALES_MANAGEMENT), null),
    GIVEN_ORDER_LEDGER("Purchase Order Ledger", ModuleType.LEDGER, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_CONDITION_LEDGER("Purchase Condition Ledger", ModuleType.LEDGER, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_OFFER_LEDGER("Purchase Offer Ledger", ModuleType.LEDGER, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    PURCHASE_REQUEST_LEDGER("Purchase Request Ledger", ModuleType.LEDGER, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),
    CASHBOX_TRANSACTION_LEDGER("Cash Account Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    BANK_TRANSACTION_LEDGER("Bank Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    RESPONSIBILITY_CENTER_TRANSACTION_LEDGER("Responsibility Center Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.FINANCIAL_MANAGEMENT, ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT), null),
    PROJECT_TRANSACTION_LEDGER("Project Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.FINANCIAL_MANAGEMENT, ModuleEnum.SALES_MANAGEMENT, ModuleEnum.PURCHASING_MANAGEMENT, ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    SERVICE_TRANSACTION_LEDGER("Service Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    EXPENSE_TRANSACTION_LEDGER("Expense Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.SERVICE_EXPENSE_MANAGEMENT), null),
    FIXED_ASSETS_TRANSACTION_LEDGER("Fixed Asset Transaction Ledger", ModuleType.LEDGER, List.of(ModuleEnum.FINANCIAL_MANAGEMENT), null),
    IMPORT_FILES_DEFINITION_CARD("Import  files", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.PURCHASING_MANAGEMENT), null),

    //settings module items
    USER_DEFINITION_CARD("Users", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SETTINGS), null),
    ROLE_DEFINITION_CARD("Users Roles", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SETTINGS), null),
    USER_GROUP_DEFINITION_CARD("Users Groups", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SETTINGS), null),
    PRIVILEGE_DEFINITION_CARD("Privileges", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SETTINGS), null),
    TAX_DEFINITION_CARD("Tax Definition Card", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SETTINGS), null),
    ORGANIZATION_PARAMETERS("Organization Parameters", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SETTINGS), null),
    SYSTEM_SETTINGS("System Settings", ModuleType.DEFINITION_CARD, List.of(ModuleEnum.SETTINGS), null);


    private final String displayName;
    private final ModuleType moduleType;
    private final List<IModule> parent;
    private final Class<?> clazz;

    ModuleItemEnum(String displayName, ModuleType moduleType, List<IModule> parent, Class<?> clazz) {
        this.displayName = displayName;
        this.moduleType = moduleType;
        this.parent = parent;
        this.clazz = clazz;
    }

    public Set<String> getFields() {
        if (clazz == null) {
            return Set.of();
        }
        if (clazz.isRecord()) {
            // Record alanları
            RecordComponent[] components = clazz.getRecordComponents();
            return Arrays.stream(components)
                    .map(RecordComponent::getName)
                    .collect(Collectors.toSet());
        } else {
            // Normal class alanları
            Field[] fields = clazz.getDeclaredFields();
            return Arrays.stream(fields)
                    .map(Field::getName)
                    .collect(Collectors.toSet());
        }
    }

    @Override
    public String getDisplayName() {
        return displayName;
    }

    @Override
    public ModuleType getModuleType() {
        return moduleType;
    }

    @Override
    public List<IModule> getParent() {
        return parent;
    }
}
