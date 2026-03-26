import 'package:auto_route/auto_route.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/theme/extensions/module_icon_colors_extension.dart';
import 'package:vaps_erp/features/modules/presentation/components/module_card_icons.dart';
import 'package:vaps_erp/generated/l10n.dart';

class Module with EquatableMixin {
  final String id;
  final int orderNumber;
  final String displayName;
  final ModuleMetadata metadata;
  final String type;
  final List<Module> submenus;

  const Module({
    required this.id,
    required this.orderNumber,
    required this.displayName,
    required this.metadata,
    required this.type,
    required this.submenus,
  });

  @override
  List<Object?> get props => [
    id,
    orderNumber,
    displayName,
    metadata,
    type,
    submenus,
  ];
}

enum ModuleMetadata {
  // === Submenus ===
  definitionCards('DEFINITION_CARDS'),
  documents('DOCUMENTS'),
  ledgers('LEDGERS'),

  //& Stock Management
  stockManagement('STOCK_MANAGEMENT'),

  // === Definition Cards ===
  productDefinitionCard('PRODUCT_DEFINITION_CARD'),
  colorDefinitionCard('COLOR_DEFINITION_CARD'),
  colorGroupDefinitionCard('COLOR_GROUP_DEFINITION_CARD'),
  colorGroupDetailsCard('COLOR_GROUP_DETAILS_CARD'),
  unitDefinitionCard('UNIT_DEFINITION_CARD'),
  sizeDefinitionCard('SIZE_DEFINITION_CARD'),
  sizeGroupCard('SIZE_GROUP_CARD'),
  sizeGroupDetailCard('SIZE_GROUP_DETAIL_CARD'),
  priceListDefinitionCard('PRICE_LIST_DEFINITION_CARD'),
  priceDefinitionCard('PRICE_DEFINITION_CARD'),
  barcodeDefinitionCard('BARCODE_DEFINITION_CARD'),
  warehouseDefinitionCard('WAREHOUSE_DEFINITION_CARD'),
  mainGroupDefinitionCard('MAIN_GROUP_DEFINITION_CARD'),
  subGroupDefinitionCard('SUB_GROUP_DEFINITION_CARD'),
  categoryDefinitionCard('CATEGORY_DEFINITION_CARD'),
  brandModelDefinitionCard('BRAND_MODEL_DEFINITION_CARD'),
  manufacturerDefinitionCard('MANUFACTURER_DEFINITION_CARD'),
  shelfDefinitionCard('SHELF_DEFINITION_CARD'),
  serialNumberDefinitionCard('SERIAL_NUMBER_DEFINITION_CARD'),
  movementGroupCard('MOVEMENT_GROUP_CARD'),

  // === Documents ===
  warehouseEntryDocument('WAREHOUSE_ENTRY_DOCUMENT'),
  countEntryWarehouseDocument('COUNT_ENTRY_WAREHOUSE_DOCUMENT'),
  transferExitWarehouseDocument('TRANSFER_EXIT_WAREHOUSE_DOCUMENT'),
  countExitWarehouseDocument('COUNT_EXIT_WAREHOUSE_DOCUMENT'),
  consumableExitWarehouseDocument('CONSUMABLE_EXIT_WAREHOUSE_DOCUMENT'),
  interWarehouseTransferDocument('INTER_WAREHOUSE_TRANSFER_DOCUMENT'),
  interWarehouseShippingDocument('INTER_WAREHOUSE_SHIPPING_DOCUMENT'),
  interWarehouseOrderDocument('INTER_WAREHOUSE_ORDER_DOCUMENT'),
  productTransferSlip('PRODUCT_TRANSFER_SLIP'),
  countingResultsSlip('COUNTING_RESULTS_SLIP'),

  // === Ledgers ===
  stockMovementLedger('STOCK_MOVEMENT_LEDGER'),
  stockCountResultsLedger('STOCK_COUNT_RESULTS_LEDGER'),
  serialNumberMovementLedger('SERIAL_NUMBER_MOVEMENT_LEDGER'),
  colorMovementLedger('COLOR_MOVEMENT_LEDGER'),
  sizeMovementLedger('SIZE_MOVEMENT_LEDGER'),
  batchMovementLedger('BATCH_MOVEMENT_LEDGER'),
  generalStockMovementLedger('GENERAL_STOCK_MOVEMENT_LEDGER'),

  //& Sales Management
  salesManagement('SALES_MANAGEMENT'),

  // === Definition Cards ===
  customerDefinitionCard('CUSTOMER_DEFINITION_CARD'),
  customsDefinitionCard('CUSTOMS_DEFINITION_CARD'),
  customerMainGroupDefinitionCard('CUSTOMER_MAIN_GROUP_DEFINITION_CARD'),
  customerSubGroupDefinitionCard('CUSTOMER_SUB_GROUP_DEFINITION_CARD'),
  addressDefinitionCard('ADDRESS_DEFINITION_CARD'),
  areaDefinitionCard('AREA_DEFINITION_CARD'),
  storeBranchDefinitionCard('STORE_BRANCH_DEFINITION_CARD'),
  responsibilityCenterDefinitionCard('RESPONSIBILITY_CENTER_DEFINITION_CARD'),
  projectDefinitionCard('PROJECT_DEFINITION_CARD'),

  // === Documents ===
  receivedOrder('RECEIVED_ORDER'),
  saleWaybill('SALE_WAYBILL'),
  saleInvoice('SALE_INVOICE'),
  saleOffer('SALE_OFFER'),
  salesReturnRequest('SALES_RETURN_REQUEST'),
  conditionOfSale('CONDITION_OF_SALE'),
  saleReturnWaybill('SALE_RETURN_WAYBILL'),
  saleReturnInvoice('SALE_RETURN_INVOICE'),
  priceChangeVoucher('PRICE_CHANGE_VOUCHER'),
  saleOrder('SALE_ORDER'),

  // === Ledgers ===
  customerTransactionLedger('CUSTOMER_TRANSACTION_LEDGER'),
  generalCustomerTransactionLedger('GENERAL_CUSTOMER_TRANSACTION_LEDGER'),
  receivedOrderLedger('RECEIVED_ORDER_LEDGER'),
  customerSaleConditionLedger('CUSTOMER_SALE_CONDITION_LEDGER'),
  saleOfferLedger('SALE_OFFER_LEDGER'),
  responsibilityCenterTransactionLedger(
    'RESPONSIBILITY_CENTER_TRANSACTION_LEDGER',
  ),
  projectTransactionLedger('PROJECT_TRANSACTION_LEDGER'),

  //& Purchasing Management
  purchasingManagement('PURCHASING_MANAGEMENT'),
  importFilesDefinitionCard('IMPORT_FILES_DEFINITION_CARD'),

  givenOrder('GIVEN_ORDER'),
  purchaseWaybill('PURCHASE_WAYBILL'),
  purchaseInvoice('PURCHASE_INVOICE'),
  purchaseRequest('PURCHASE_REQUEST'),
  purchaseOffer('PURCHASE_OFFER'),
  purchaseReturnRequest('PURCHASE_RETURN_REQUEST'),
  conditionOfPurchase('CONDITION_OF_PURCHASE'),
  purchaseCondition('PURCHASE_CONDITION'),
  purchaseReturnWaybill('PURCHASE_RETURN_WAYBILL'),
  purchaseReturnInvoice('PURCHASE_RETURN_INVOICE'),

  givenOrderLedger('GIVEN_ORDER_LEDGER'),
  purchaseConditionLedger('PURCHASE_CONDITION_LEDGER'),
  purchaseOfferLedger('PURCHASE_OFFER_LEDGER'),
  purchaseRequestLedger('PURCHASE_REQUEST_LEDGER'),

  financialManagement('FINANCIAL_MANAGEMENT'),
  cashRegisterDefinitionCard('CASH_REGISTER_DEFINITION_CARD'),
  bankDefinitionCard('BANK_DEFINITION_CARD'),
  fixedAssetsDefinitionCard('FIXED_ASSETS_DEFINITION_CARD'),

  cashIncome('CASH_INCOME'),
  cashPayment('CASH_PAYMENT'),
  incomingBankTransfer('INCOMING_BANK_TRANSFER'),
  outgoingBankTransfer('OUTGOING_BANK_TRANSFER'),
  accountOpeningSlip('ACCOUNT_OPENING_SLIP'),
  debitNote('DEBIT_NOTE'),
  creditNote('CREDIT_NOTE'),
  generalPurposeTransferSlip('GENERAL_PURPOSE_TRANSFER_SLIP'),

  cashboxTransactionLedger('CASHBOX_TRANSACTION_LEDGER'),
  bankTransactionLedger('BANK_TRANSACTION_LEDGER'),
  fixedAssetsTransactionLedger('FIXED_ASSETS_TRANSACTION_LEDGER'),

  serviceExpenseManagement('SERVICE_EXPENSE_MANAGEMENT'),
  serviceDefinitionCard('SERVICE_DEFINITION_CARD'),
  serviceMainGroupCard('SERVICE_MAIN_GROUP_CARD'),
  serviceSubGroupCard('SERVICE_SUB_GROUP_CARD'),
  expenseDefinitionCard('EXPENSE_DEFINITION_CARD'),
  expenseMainGroupCard('EXPENSE_MAIN_GROUP_CARD'),
  expenseSubGroupCard('EXPENSE_SUB_GROUP_CARD'),

  serviceRecipe('SERVICE_RECIPE'),
  serviceSalesContract('SERVICE_SALES_CONTRACT'),
  servicePurchaseContract('SERVICE_PURCHASE_CONTRACT'),
  serviceTransactionLedger('SERVICE_TRANSACTION_LEDGER'),
  expenseTransactionLedger('EXPENSE_TRANSACTION_LEDGER'),

  settings('SETTINGS'),
  userDefinitionCard('USER_DEFINITION_CARD'),
  roleDefinitionCard('ROLE_DEFINITION_CARD'),
  userGroupDefinitionCard('USER_GROUP_DEFINITION_CARD'),
  privilegeDefinitionCard('PRIVILEGE_DEFINITION_CARD'),
  taxDefinitionCard('TAX_DEFINITION_CARD'),
  systemSettings('SYSTEM_SETTINGS'),
  organizationParameters('ORGANIZATION_PARAMETERS'),
  printSettings('PRINT_SETTINGS'),
  reportSettings('REPORT_SETTING'),

  reports('REPORTS'),
  stockReports('Stok Raporu');

  final String name;
  const ModuleMetadata(this.name);

  static ModuleMetadata fromCode(String code) {
    return ModuleMetadata.values.firstWhere(
      (e) => e.name == code,
      orElse: () => throw ArgumentError.value(
        '$code not found in ModuleMetdata',
        code.toString(),
      ),
    );
  }
}

extension ModuleTranslateExt on ModuleMetadata {
  String localize(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      // Submenus
      ModuleMetadata.definitionCards => s.moduleDefinitionCards,
      ModuleMetadata.documents => s.moduleDocuments,
      ModuleMetadata.ledgers => s.moduleLedgers,

      // Stock Management
      ModuleMetadata.stockManagement => s.moduleStockManagement,

      // Definition Cards (stock)
      ModuleMetadata.productDefinitionCard => s.moduleProductDefinitionCard,
      ModuleMetadata.colorDefinitionCard => s.moduleColorDefinitionCard,
      ModuleMetadata.colorGroupDefinitionCard =>
        s.moduleColorGroupDefinitionCard,
      ModuleMetadata.colorGroupDetailsCard => s.moduleColorGroupDetailsCard,
      ModuleMetadata.unitDefinitionCard => s.moduleUnitDefinitionCard,
      ModuleMetadata.sizeDefinitionCard => s.moduleSizeDefinitionCard,
      ModuleMetadata.sizeGroupCard => s.moduleSizeGroupCard,
      ModuleMetadata.sizeGroupDetailCard => s.moduleSizeGroupDetailCard,
      ModuleMetadata.priceListDefinitionCard => s.modulePriceListDefinitionCard,
      ModuleMetadata.priceDefinitionCard => s.modulePriceDefinitionCard,
      ModuleMetadata.barcodeDefinitionCard => s.moduleBarcodeDefinitionCard,
      ModuleMetadata.warehouseDefinitionCard => s.moduleWarehouseDefinitionCard,
      ModuleMetadata.mainGroupDefinitionCard => s.moduleMainGroupDefinitionCard,
      ModuleMetadata.subGroupDefinitionCard => s.moduleSubGroupDefinitionCard,
      ModuleMetadata.categoryDefinitionCard => s.moduleCategoryDefinitionCard,
      ModuleMetadata.brandModelDefinitionCard =>
        s.moduleBrandModelDefinitionCard,
      ModuleMetadata.manufacturerDefinitionCard =>
        s.moduleManufacturerDefinitionCard,
      ModuleMetadata.shelfDefinitionCard => s.moduleShelfDefinitionCard,
      ModuleMetadata.serialNumberDefinitionCard =>
        s.moduleSerialNumberDefinitionCard,
      ModuleMetadata.movementGroupCard => s.moduleMovementGroupCard,

      // Documents (stock)
      ModuleMetadata.warehouseEntryDocument =>
        s.moduleTransferEntryWarehouseDocument,
      ModuleMetadata.countEntryWarehouseDocument =>
        s.moduleCountEntryWarehouseDocument,
      ModuleMetadata.transferExitWarehouseDocument =>
        s.moduleTransferExitWarehouseDocument,
      ModuleMetadata.countExitWarehouseDocument =>
        s.moduleCountExitWarehouseDocument,
      ModuleMetadata.consumableExitWarehouseDocument =>
        s.moduleConsumableExitWarehouseDocument,
      ModuleMetadata.interWarehouseTransferDocument =>
        s.moduleInterWarehouseTransferDocument,
      ModuleMetadata.interWarehouseShippingDocument =>
        s.moduleInterWarehouseShippingDocument,
      ModuleMetadata.interWarehouseOrderDocument =>
        s.moduleInterWarehouseOrderDocument,
      ModuleMetadata.productTransferSlip => s.moduleProductTransferSlip,
      ModuleMetadata.countingResultsSlip => s.moduleCountingResultsSlip,

      // Ledgers (stock)
      ModuleMetadata.stockMovementLedger => s.moduleStockMovementLedger,
      ModuleMetadata.stockCountResultsLedger => s.moduleStockCountResultsLedger,
      ModuleMetadata.serialNumberMovementLedger =>
        s.moduleSerialNumberMovementLedger,
      ModuleMetadata.colorMovementLedger => s.moduleColorMovementLedger,
      ModuleMetadata.sizeMovementLedger => s.moduleSizeMovementLedger,
      ModuleMetadata.batchMovementLedger => s.moduleBatchMovementLedger,
      ModuleMetadata.generalStockMovementLedger =>
        s.moduleGeneralStockMovementLedger,

      // Sales Management
      ModuleMetadata.salesManagement => s.moduleSalesManagement,

      // Definition Cards (sales)
      ModuleMetadata.customerDefinitionCard => s.moduleCustomerDefinitionCard,
      ModuleMetadata.customsDefinitionCard => s.moduleCustomsDefinitionCard,
      ModuleMetadata.customerMainGroupDefinitionCard =>
        s.moduleCustomerMainGroupDefinitionCard,
      ModuleMetadata.customerSubGroupDefinitionCard =>
        s.moduleCustomerSubGroupDefinitionCard,
      ModuleMetadata.addressDefinitionCard => s.moduleAddressDefinitionCard,
      ModuleMetadata.areaDefinitionCard => s.moduleAreaDefinitionCard,
      ModuleMetadata.storeBranchDefinitionCard =>
        s.moduleStoreBranchDefinitionCard,
      ModuleMetadata.responsibilityCenterDefinitionCard =>
        s.moduleResponsibilityCenterDefinitionCard,
      ModuleMetadata.projectDefinitionCard => s.moduleProjectDefinitionCard,

      // Documents (sales)
      ModuleMetadata.receivedOrder => s.moduleReceivedOrder,
      ModuleMetadata.saleWaybill => s.moduleSaleWaybill,
      ModuleMetadata.saleInvoice => s.moduleSaleInvoice,
      ModuleMetadata.saleOffer => s.moduleSaleOffer,
      ModuleMetadata.salesReturnRequest => s.moduleSalesReturnRequest,
      ModuleMetadata.conditionOfSale => s.moduleConditionOfSale,
      ModuleMetadata.saleReturnWaybill => s.moduleSaleReturnWaybill,
      ModuleMetadata.saleReturnInvoice => s.moduleSaleReturnInvoice,
      ModuleMetadata.priceChangeVoucher => s.modulePriceChangeVoucher,
      ModuleMetadata.saleOrder =>
        s.moduleReceivedOrder, // TODO: добавь moduleSaleOrder
      // Ledgers (sales)
      ModuleMetadata.customerTransactionLedger =>
        s.moduleCustomerTransactionLedger,
      ModuleMetadata.generalCustomerTransactionLedger =>
        s.moduleGeneralCustomerTransactionLedger,
      ModuleMetadata.receivedOrderLedger => s.moduleReceivedOrderLedger,
      ModuleMetadata.customerSaleConditionLedger =>
        s.moduleCustomerSaleConditionLedger,
      ModuleMetadata.saleOfferLedger => s.moduleSaleOfferLedger,
      ModuleMetadata.responsibilityCenterTransactionLedger =>
        s.moduleResponsibilityCenterTransactionLedger,
      ModuleMetadata.projectTransactionLedger =>
        s.moduleProjectTransactionLedger,

      // Purchasing Management
      ModuleMetadata.purchasingManagement => s.modulePurchasingManagement,
      ModuleMetadata.importFilesDefinitionCard =>
        s.moduleImportFilesDefinitionCard,

      // Documents (purchasing)
      ModuleMetadata.givenOrder => s.moduleGivenOrder,
      ModuleMetadata.purchaseWaybill => s.modulePurchaseWaybill,
      ModuleMetadata.purchaseInvoice => s.modulePurchaseInvoice,
      ModuleMetadata.purchaseRequest => s.modulePurchaseRequest,
      ModuleMetadata.purchaseOffer => s.modulePurchaseOffer,
      ModuleMetadata.purchaseReturnRequest => s.modulePurchaseReturnRequest,
      ModuleMetadata.conditionOfPurchase => s.moduleConditionOfPurchase,
      ModuleMetadata.purchaseCondition =>
        s.modulePurchaseConditionLedger, // TODO: добавь modulePurchaseCondition
      ModuleMetadata.purchaseReturnWaybill => s.modulePurchaseReturnWaybill,
      ModuleMetadata.purchaseReturnInvoice => s.modulePurchaseReturnInvoice,

      // Ledgers (purchasing)
      ModuleMetadata.givenOrderLedger => s.moduleGivenOrderLedger,
      ModuleMetadata.purchaseConditionLedger => s.modulePurchaseConditionLedger,
      ModuleMetadata.purchaseOfferLedger => s.modulePurchaseOfferLedger,
      ModuleMetadata.purchaseRequestLedger => s.modulePurchaseRequestLedger,

      // Financial Management
      ModuleMetadata.financialManagement => s.moduleFinancialManagement,
      ModuleMetadata.cashRegisterDefinitionCard =>
        s.moduleCashRegisterDefinitionCard,
      ModuleMetadata.bankDefinitionCard => s.moduleBankDefinitionCard,
      ModuleMetadata.fixedAssetsDefinitionCard =>
        s.moduleFixedAssetsDefinitionCard,

      ModuleMetadata.cashIncome => s.moduleCashIncome,
      ModuleMetadata.cashPayment => s.moduleCashPayment,
      ModuleMetadata.incomingBankTransfer => s.moduleIncomingBankTransfer,
      ModuleMetadata.outgoingBankTransfer => s.moduleOutgoingBankTransfer,
      ModuleMetadata.accountOpeningSlip => s.moduleAccountOpeningSlip,
      ModuleMetadata.debitNote => s.moduleDebitNote,
      ModuleMetadata.creditNote => s.moduleCreditNote,
      ModuleMetadata.generalPurposeTransferSlip =>
        s.moduleGeneralPurposeTransferSlip,

      ModuleMetadata.cashboxTransactionLedger =>
        s.moduleCashboxTransactionLedger,
      ModuleMetadata.bankTransactionLedger => s.moduleBankTransactionLedger,
      ModuleMetadata.fixedAssetsTransactionLedger =>
        s.moduleFixedAssetsTransactionLedger,

      // Service & Expense Management
      ModuleMetadata.serviceExpenseManagement =>
        s.moduleServiceExpenseManagement,
      ModuleMetadata.serviceDefinitionCard => s.moduleServiceDefinitionCard,
      ModuleMetadata.serviceMainGroupCard => s.moduleServiceMainGroupCard,
      ModuleMetadata.serviceSubGroupCard => s.moduleServiceSubGroupCard,
      ModuleMetadata.expenseDefinitionCard => s.moduleExpenseDefinitionCard,
      ModuleMetadata.expenseMainGroupCard => s.moduleExpenseMainGroupCard,
      ModuleMetadata.expenseSubGroupCard => s.moduleExpenseSubGroupCard,

      ModuleMetadata.serviceRecipe => s.moduleServiceRecipe,
      ModuleMetadata.serviceSalesContract => s.moduleServiceSalesContract,
      ModuleMetadata.servicePurchaseContract => s.moduleServicePurchaseContract,
      ModuleMetadata.serviceTransactionLedger =>
        s.moduleServiceTransactionLedger,
      ModuleMetadata.expenseTransactionLedger =>
        s.moduleExpenseTransactionLedger,

      // Settings
      ModuleMetadata.settings => s.moduleSettings,
      ModuleMetadata.userDefinitionCard => s.moduleUserDefinitionCard,
      ModuleMetadata.roleDefinitionCard => s.moduleRoleDefinitionCard,
      ModuleMetadata.userGroupDefinitionCard => s.moduleUserGroupDefinitionCard,
      ModuleMetadata.privilegeDefinitionCard => s.modulePrivilegeDefinitionCard,
      ModuleMetadata.taxDefinitionCard => s.moduleTaxDefinitionCard,
      ModuleMetadata.systemSettings => s.moduleSystemSettings,
      ModuleMetadata.organizationParameters => s.moduleOrganizationParameters,
      ModuleMetadata.printSettings => s.modulePrintSettings,
      ModuleMetadata.reportSettings => s.moduleReportSetting,

      // Reports
      ModuleMetadata.reports => s.moduleReports,
      ModuleMetadata.stockReports =>
        'Stock reports', // TODO: добавь ключи для отчётов
    };
  }
}

extension ModuleIconDataExt on ModuleMetadata {
  IconData get moduleIcon => switch (this) {
    ModuleMetadata.stockManagement => ModuleCardIcons.warehouse,
    ModuleMetadata.salesManagement => ModuleCardIcons.shopping_cart,
    ModuleMetadata.purchasingManagement => ModuleCardIcons.shopping_basket,
    ModuleMetadata.financialManagement => ModuleCardIcons.wallet,
    ModuleMetadata.serviceExpenseManagement => ModuleCardIcons.hand_meal,
    ModuleMetadata.settings => ModuleCardIcons.settings,
    ModuleMetadata.reports => ModuleCardIcons.arena,
    _ => throw UnimplementedError('No icon defined for $name'),
  };

  Color moduleIconColor(BuildContext context) {
    final scheme = Theme.of(context).extension<BrandColors>()!;
    return switch (this) {
      ModuleMetadata.stockManagement => scheme.purple,
      ModuleMetadata.salesManagement => scheme.darkYellow,
      ModuleMetadata.purchasingManagement => scheme.blue,
      ModuleMetadata.financialManagement => scheme.red,
      ModuleMetadata.serviceExpenseManagement => scheme.green,
      ModuleMetadata.settings => scheme.grey,
      ModuleMetadata.reports => scheme.red,
      _ => throw UnimplementedError('No color defined for $name'),
    };
  }

  String get submenuIcon => switch (this) {
    ModuleMetadata.definitionCards =>
      "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
    ModuleMetadata.documents =>
      "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-file-text-icon lucide-file-text\"><path d=\"M15 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7Z\"/><path d=\"M14 2v4a2 2 0 0 0 2 2h4\"/><path d=\"M10 9H8\"/><path d=\"M16 13H8\"/><path d=\"M16 17H8\"/></svg>",
    ModuleMetadata.ledgers =>
      "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-shopping-basket-icon lucide-shopping-basket\"><path d=\"m15 11-1 9\"/><path d=\"m19 11-4-7\"/><path d=\"M2 11h20\"/><path d=\"m3.5 11 1.6 7.4a2 2 0 0 0 2 1.6h9.8a2 2 0 0 0 2-1.6l1.7-7.4\"/><path d=\"M4.5 15.5h15\"/><path d=\"m5 11 4-7\"/><path d=\"m9 11 1 9\"/></svg>",
    _ => throw UnimplementedError('No submenu icon defined for $name'),
  };
}

extension ModuleRoutingExt on ModuleMetadata {
  PageRouteInfo<void> route(String title) => switch (this) {
    /// Stock Management
    ///
    /// Definition Cards
    ModuleMetadata.productDefinitionCard => const ProductsRoute(),
    ModuleMetadata.colorDefinitionCard => const ColorDefinitionsRoute(),
    ModuleMetadata.colorGroupDefinitionCard =>
      const ColorGroupsDefinitionRoute(),
    ModuleMetadata.colorGroupDetailsCard => throw UnimplementedError(),
    ModuleMetadata.unitDefinitionCard => const UnitsDefinitionRoute(),
    ModuleMetadata.sizeDefinitionCard => throw UnimplementedError(),
    ModuleMetadata.sizeGroupCard => throw UnimplementedError(),
    ModuleMetadata.sizeGroupDetailCard => throw UnimplementedError(),
    ModuleMetadata.priceListDefinitionCard => throw UnimplementedError(),
    ModuleMetadata.priceDefinitionCard => const PriceDefinitionsRoute(),
    ModuleMetadata.barcodeDefinitionCard => const BarcodeDefinitionRoute(),
    ModuleMetadata.warehouseDefinitionCard => const WarehouseDefinitionsRoute(),
    ModuleMetadata.mainGroupDefinitionCard => MainGroupCardsRoute(title: title),
    ModuleMetadata.subGroupDefinitionCard => SubgroupCardsRoute(title: title),
    ModuleMetadata.categoryDefinitionCard => CategoryCardsRoute(title: title),
    ModuleMetadata.brandModelDefinitionCard => BrandCardsRoute(title: title),
    ModuleMetadata.manufacturerDefinitionCard => ManufacturerCardsRoute(
      title: title,
    ),
    ModuleMetadata.shelfDefinitionCard => ShelfCardsRoute(title: title),
    ModuleMetadata.serialNumberDefinitionCard => throw UnimplementedError(),

    /// Documents
    ModuleMetadata.warehouseEntryDocument => WarehouseEntryDocumentsRoute(
      title: title,
    ),
    ModuleMetadata.countEntryWarehouseDocument =>
      CountEntryWarehouseDocumentsRoute(title: title),
    ModuleMetadata.transferExitWarehouseDocument =>
      TransferExitWarehouseDocumentsRoute(title: title),
    ModuleMetadata.countExitWarehouseDocument =>
      CountExitWarehouseDocumentsRoute(title: title),
    ModuleMetadata.consumableExitWarehouseDocument =>
      ConsumableExitWarehouseDocumentsRoute(title: title),
    ModuleMetadata.interWarehouseTransferDocument =>
      InterWarehouseTransferDocumentsRoute(title: title),
    ModuleMetadata.interWarehouseShippingDocument =>
      InterWarehouseShippingDocumentsRoute(title: title),
    ModuleMetadata.interWarehouseOrderDocument =>
      InterWarehouseOrderDocumentsRoute(title: title),
    ModuleMetadata.productTransferSlip => ProductTransferSlipDocumentsRoute(
      title: title,
    ),
    ModuleMetadata.countingResultsSlip => CountingResultsSlipDocumentsRoute(
      title: title,
    ),

    /// Sales Management'
    ///
    /// Documents
    ModuleMetadata.saleWaybill => SaleWaybillDocumentsRoute(title: title),
    ModuleMetadata.saleReturnWaybill => SaleReturnWaybillDocumentsRoute(
      title: title,
    ),
    ModuleMetadata.receivedOrder => ReceivedOrderDocumentsRoute(title: title),
    ModuleMetadata.saleOffer => SaleOfferDocumentsRoute(title: title),
    ModuleMetadata.saleInvoice => SaleInvoiceDocumentsRoute(title: title),

    /// Purchasing Management'
    ///
    /// Documents
    ModuleMetadata.purchaseReturnWaybill => PurchaseReturnWaybillDocumentsRoute(
      title: title,
    ),
    ModuleMetadata.purchaseWaybill => PurchaseWaybillDocumentsRoute(
      title: title,
    ),
    ModuleMetadata.givenOrder => GivenOrderDocumentsRoute(title: title),
    ModuleMetadata.purchaseOffer => PurchaseOfferDocumentsRoute(title: title),
    ModuleMetadata.purchaseRequest => PurchaseRequestDocumentsRoute(
      title: title,
    ),
    _ => throw UnimplementedError('No route defined for $name'),
  };
}
