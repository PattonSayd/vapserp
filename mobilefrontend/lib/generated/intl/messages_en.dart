// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(email) =>
      "The email has been sent to ${email}. Please follow the link in the email to set a new password.";

  static String m1(minLength) => "Must be at least ${minLength} characters";

  static String m2(maxLength) => "Must be at most ${maxLength} characters";

  static String m3(email) =>
      "A verification code was sent to ${email}. Please enter it to continue";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appAppearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "appTitle": MessageLookupByLibrary.simpleMessage(
      "Flutter Demo application",
    ),
    "chooseTheLanguage": MessageLookupByLibrary.simpleMessage(
      "Choose the language",
    ),
    "chooseThemeMode": MessageLookupByLibrary.simpleMessage("Theme Mode"),
    "companyName": MessageLookupByLibrary.simpleMessage("Company Name"),
    "complete": MessageLookupByLibrary.simpleMessage("Complete"),
    "confirmation": MessageLookupByLibrary.simpleMessage("Confirmation"),
    "create": MessageLookupByLibrary.simpleMessage("Create"),
    "dark": MessageLookupByLibrary.simpleMessage("Dark"),
    "domain": MessageLookupByLibrary.simpleMessage("Domain"),
    "domainOrIp": MessageLookupByLibrary.simpleMessage("Domain or IP"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Don’t have an account?",
    ),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailHasBeenSent": m0,
    "emailInvalid": MessageLookupByLibrary.simpleMessage(
      "Please ensure the email entered is valid",
    ),
    "fieldIsRequired": MessageLookupByLibrary.simpleMessage(
      "Field is required",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot password?"),
    "light": MessageLookupByLibrary.simpleMessage("Light"),
    "logIn": MessageLookupByLibrary.simpleMessage("Log In"),
    "moduleAccountOpeningSlip": MessageLookupByLibrary.simpleMessage(
      "Account opening voucher",
    ),
    "moduleAddressDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Addresses",
    ),
    "moduleAreaDefinitionCard": MessageLookupByLibrary.simpleMessage("Areas"),
    "moduleBankDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Bank accounts",
    ),
    "moduleBankTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Bank transaction ledger",
    ),
    "moduleBarcodeDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Barcodes",
    ),
    "moduleBatchMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Batch movement ledger",
    ),
    "moduleBrandModelDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Brand-models",
    ),
    "moduleCashIncome": MessageLookupByLibrary.simpleMessage(
      "Cash receipt voucher",
    ),
    "moduleCashPayment": MessageLookupByLibrary.simpleMessage(
      "Cash payment voucher",
    ),
    "moduleCashRegisterDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Cash accounts",
    ),
    "moduleCashboxTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Cash account transaction ledger",
    ),
    "moduleCategoryDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Categories",
    ),
    "moduleColorDefinitionCard": MessageLookupByLibrary.simpleMessage("Colors"),
    "moduleColorGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Colors groups",
    ),
    "moduleColorGroupDetailsCard": MessageLookupByLibrary.simpleMessage(
      "Colors group details",
    ),
    "moduleColorMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Color movement ledger",
    ),
    "moduleConditionOfPurchase": MessageLookupByLibrary.simpleMessage(
      "Purchase condition",
    ),
    "moduleConditionOfSale": MessageLookupByLibrary.simpleMessage(
      "Sale condition",
    ),
    "moduleConstruction": MessageLookupByLibrary.simpleMessage("Construction"),
    "moduleConsumableExitWarehouseDocument":
        MessageLookupByLibrary.simpleMessage("Material consumption ıssue"),
    "moduleCountEntryWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Stock count entry",
    ),
    "moduleCountExitWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Stock count adjustment",
    ),
    "moduleCountingResultsSlip": MessageLookupByLibrary.simpleMessage(
      "Stock count result entry",
    ),
    "moduleCreditNote": MessageLookupByLibrary.simpleMessage("Credit note"),
    "moduleCrm": MessageLookupByLibrary.simpleMessage("CRM"),
    "moduleCustomerDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Business partners",
    ),
    "moduleCustomerMainGroupDefinitionCard":
        MessageLookupByLibrary.simpleMessage("Business partners main groups"),
    "moduleCustomerSaleConditionLedger": MessageLookupByLibrary.simpleMessage(
      "Sale condition ledger",
    ),
    "moduleCustomerSubGroupDefinitionCard":
        MessageLookupByLibrary.simpleMessage("Business partners sub groups"),
    "moduleCustomerTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Business partners transaction ledger",
    ),
    "moduleCustomsDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Customs definition card",
    ),
    "moduleDebitNote": MessageLookupByLibrary.simpleMessage("Debit note"),
    "moduleDefinitionCards": MessageLookupByLibrary.simpleMessage(
      "Definition cards",
    ),
    "moduleDocuments": MessageLookupByLibrary.simpleMessage("Documents"),
    "moduleExpenseDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Expenses",
    ),
    "moduleExpenseMainGroupCard": MessageLookupByLibrary.simpleMessage(
      "Expenses main groups",
    ),
    "moduleExpenseSubGroupCard": MessageLookupByLibrary.simpleMessage(
      "Expenses sub groups",
    ),
    "moduleExpenseTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Expense transaction ledger",
    ),
    "moduleFinancialManagement": MessageLookupByLibrary.simpleMessage(
      "Financial management",
    ),
    "moduleFixedAssetsDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Fixed assets",
    ),
    "moduleFixedAssetsTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Fixed asset transaction ledger",
    ),
    "moduleForeignTrade": MessageLookupByLibrary.simpleMessage("Foreign trade"),
    "moduleGeneralAccounting": MessageLookupByLibrary.simpleMessage(
      "General accounting",
    ),
    "moduleGeneralCustomerTransactionLedger":
        MessageLookupByLibrary.simpleMessage(
          "General account transaction ledger",
        ),
    "moduleGeneralPurposeTransferSlip": MessageLookupByLibrary.simpleMessage(
      "General transfer voucher",
    ),
    "moduleGeneralStockMovementLedger": MessageLookupByLibrary.simpleMessage(
      "General stock movement ledger",
    ),
    "moduleGivenOrder": MessageLookupByLibrary.simpleMessage("Purchase order"),
    "moduleGivenOrderLedger": MessageLookupByLibrary.simpleMessage(
      "Purchase order ledger",
    ),
    "moduleHumanResources": MessageLookupByLibrary.simpleMessage(
      "Human resources",
    ),
    "moduleImportFilesDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Import  files",
    ),
    "moduleIncomingBankTransfer": MessageLookupByLibrary.simpleMessage(
      "Incoming bank transfer",
    ),
    "moduleInterWarehouseOrderDocument": MessageLookupByLibrary.simpleMessage(
      "Inter-warehouse transfer order",
    ),
    "moduleInterWarehouseShippingDocument":
        MessageLookupByLibrary.simpleMessage("Inter-warehouse transport note"),
    "moduleInterWarehouseTransferDocument":
        MessageLookupByLibrary.simpleMessage("Inter-warehouse transfer note"),
    "moduleLedgers": MessageLookupByLibrary.simpleMessage("Ledgers"),
    "moduleMainGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Products main groups",
    ),
    "moduleManufacturerDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Manufacturers",
    ),
    "moduleMovementGroupCard": MessageLookupByLibrary.simpleMessage(
      "Movement groups",
    ),
    "moduleOrganizationParameters": MessageLookupByLibrary.simpleMessage(
      "Organization parameters",
    ),
    "moduleOutgoingBankTransfer": MessageLookupByLibrary.simpleMessage(
      "Outgoing bank transfer",
    ),
    "modulePriceChangeVoucher": MessageLookupByLibrary.simpleMessage(
      "Price change voucher",
    ),
    "modulePriceDefinitionCard": MessageLookupByLibrary.simpleMessage("Prices"),
    "modulePriceListDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Price lists",
    ),
    "modulePrintSettings": MessageLookupByLibrary.simpleMessage(
      "Print settings",
    ),
    "modulePrivilegeDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Privileges",
    ),
    "moduleProductDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Products",
    ),
    "moduleProductTransferSlip": MessageLookupByLibrary.simpleMessage(
      "Stock transfer voucher",
    ),
    "moduleProduction": MessageLookupByLibrary.simpleMessage("Production"),
    "moduleProjectDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Projects",
    ),
    "moduleProjectTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Project transaction ledger",
    ),
    "modulePurchaseConditionLedger": MessageLookupByLibrary.simpleMessage(
      "Purchase condition ledger",
    ),
    "modulePurchaseInvoice": MessageLookupByLibrary.simpleMessage(
      "Purchase ınvoice",
    ),
    "modulePurchaseOffer": MessageLookupByLibrary.simpleMessage(
      "Purchase offer",
    ),
    "modulePurchaseOfferLedger": MessageLookupByLibrary.simpleMessage(
      "Purchase offer ledger",
    ),
    "modulePurchaseRequest": MessageLookupByLibrary.simpleMessage(
      "Purchase request",
    ),
    "modulePurchaseRequestLedger": MessageLookupByLibrary.simpleMessage(
      "Purchase request ledger",
    ),
    "modulePurchaseReturnInvoice": MessageLookupByLibrary.simpleMessage(
      "Purchase return ınvoice",
    ),
    "modulePurchaseReturnRequest": MessageLookupByLibrary.simpleMessage(
      "Purchase return request",
    ),
    "modulePurchaseReturnWaybill": MessageLookupByLibrary.simpleMessage(
      "Purchase return delivery note",
    ),
    "modulePurchaseWaybill": MessageLookupByLibrary.simpleMessage(
      "Purchase receipt note",
    ),
    "modulePurchasingManagement": MessageLookupByLibrary.simpleMessage(
      "Purchasing management",
    ),
    "moduleReceivedOrder": MessageLookupByLibrary.simpleMessage("Sale order"),
    "moduleReceivedOrderLedger": MessageLookupByLibrary.simpleMessage(
      "Sale order ledger",
    ),
    "moduleReportSetting": MessageLookupByLibrary.simpleMessage(
      "Report settings",
    ),
    "moduleReports": MessageLookupByLibrary.simpleMessage("Reports"),
    "moduleResponsibilityCenterDefinitionCard":
        MessageLookupByLibrary.simpleMessage("Responsibility centers"),
    "moduleResponsibilityCenterTransactionLedger":
        MessageLookupByLibrary.simpleMessage(
          "Responsibility center transaction ledger",
        ),
    "moduleRetailSales": MessageLookupByLibrary.simpleMessage("Retail sales"),
    "moduleRoleDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Users roles",
    ),
    "moduleSaleInvoice": MessageLookupByLibrary.simpleMessage("Sale ınvoice"),
    "moduleSaleOffer": MessageLookupByLibrary.simpleMessage("Sale offer"),
    "moduleSaleOfferLedger": MessageLookupByLibrary.simpleMessage(
      "Sale offer ledger",
    ),
    "moduleSaleReturnInvoice": MessageLookupByLibrary.simpleMessage(
      "Sale return ınvoice",
    ),
    "moduleSaleReturnWaybill": MessageLookupByLibrary.simpleMessage(
      "Sale return delivery note",
    ),
    "moduleSaleWaybill": MessageLookupByLibrary.simpleMessage(
      "Sale delivery note",
    ),
    "moduleSalesManagement": MessageLookupByLibrary.simpleMessage(
      "Sales management",
    ),
    "moduleSalesReturnRequest": MessageLookupByLibrary.simpleMessage(
      "Sale return request",
    ),
    "moduleSerialNumberDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Serial number definition card",
    ),
    "moduleSerialNumberMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Serial number movement ledger",
    ),
    "moduleService": MessageLookupByLibrary.simpleMessage("Service"),
    "moduleServiceDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Services",
    ),
    "moduleServiceExpenseManagement": MessageLookupByLibrary.simpleMessage(
      "Service & Expense management",
    ),
    "moduleServiceMainGroupCard": MessageLookupByLibrary.simpleMessage(
      "Services main groups",
    ),
    "moduleServicePurchaseContract": MessageLookupByLibrary.simpleMessage(
      "Service purchase contract",
    ),
    "moduleServiceRecipe": MessageLookupByLibrary.simpleMessage(
      "Service recipe",
    ),
    "moduleServiceSalesContract": MessageLookupByLibrary.simpleMessage(
      "Service sales contract",
    ),
    "moduleServiceSubGroupCard": MessageLookupByLibrary.simpleMessage(
      "Services sub groups",
    ),
    "moduleServiceTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Service transaction ledger",
    ),
    "moduleSettings": MessageLookupByLibrary.simpleMessage("Settings"),
    "moduleShelfDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Shelves",
    ),
    "moduleSizeDefinitionCard": MessageLookupByLibrary.simpleMessage("Sizes"),
    "moduleSizeGroupCard": MessageLookupByLibrary.simpleMessage("Sizes groups"),
    "moduleSizeGroupDetailCard": MessageLookupByLibrary.simpleMessage(
      "Sizes group details",
    ),
    "moduleSizeMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Size movement ledger",
    ),
    "moduleStockCountResultsLedger": MessageLookupByLibrary.simpleMessage(
      "Stock count results ledger",
    ),
    "moduleStockManagement": MessageLookupByLibrary.simpleMessage(
      "Stock management",
    ),
    "moduleStockMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Stock movement ledger",
    ),
    "moduleStoreBranchDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Branches",
    ),
    "moduleSubGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Products sub groups",
    ),
    "moduleSystemSettings": MessageLookupByLibrary.simpleMessage(
      "System settings",
    ),
    "moduleTaxDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Tax definition card",
    ),
    "moduleTransferEntryWarehouseDocument":
        MessageLookupByLibrary.simpleMessage("Opening stock receipt"),
    "moduleTransferExitWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Opening stock ıssue",
    ),
    "moduleUnitDefinitionCard": MessageLookupByLibrary.simpleMessage("Units"),
    "moduleUserDefinitionCard": MessageLookupByLibrary.simpleMessage("Users"),
    "moduleUserGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Users groups",
    ),
    "moduleWarehouseDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Warehouses",
    ),
    "moduleWorkflow": MessageLookupByLibrary.simpleMessage("Workflow"),
    "modules": MessageLookupByLibrary.simpleMessage("Modules"),
    "mustBeAtLeastMinlengthCharacters": m1,
    "mustBeAtMostMaxlengthCharacters": m2,
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "organizationColor": MessageLookupByLibrary.simpleMessage(
      "Organization Color",
    ),
    "parameters": MessageLookupByLibrary.simpleMessage("Parameters"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordRecovery": MessageLookupByLibrary.simpleMessage(
      "Password Recovery",
    ),
    "passwordRequirementLettersNumbers": MessageLookupByLibrary.simpleMessage(
      "Password must include letters and numbers",
    ),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "rememberMe": MessageLookupByLibrary.simpleMessage("Remember me"),
    "repeatPassword": MessageLookupByLibrary.simpleMessage("Repeat Password"),
    "reset": MessageLookupByLibrary.simpleMessage("Reset"),
    "resetPassword": MessageLookupByLibrary.simpleMessage("Reset password"),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "system": MessageLookupByLibrary.simpleMessage("System"),
    "termsAndConditions": MessageLookupByLibrary.simpleMessage(
      "Terms and Conditions",
    ),
    "termsPolicy": MessageLookupByLibrary.simpleMessage(
      "By continuing, you agree to the Terms and Conditions and Privacy Policy.",
    ),
    "textSize": MessageLookupByLibrary.simpleMessage("Text size"),
    "verifyCodeWasSentToEmail": m3,
    "yourName": MessageLookupByLibrary.simpleMessage("Your Name"),
    "yourPassword": MessageLookupByLibrary.simpleMessage("Your password"),
  };
}
