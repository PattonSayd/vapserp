// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a tr locale. All the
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
  String get localeName => 'tr';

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
      "Hesap açılış fişi",
    ),
    "moduleAddressDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Adresler",
    ),
    "moduleAreaDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Bölgeler",
    ),
    "moduleBankDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Banka hesapları",
    ),
    "moduleBankTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Banka işlem föyü",
    ),
    "moduleBarcodeDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Barkodlar",
    ),
    "moduleBatchMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Parti hareket föyü",
    ),
    "moduleBrandModelDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Marka-modeller",
    ),
    "moduleCashIncome": MessageLookupByLibrary.simpleMessage(
      "Kasa tahsilat fişi",
    ),
    "moduleCashPayment": MessageLookupByLibrary.simpleMessage(
      "Kasa ödeme fişi",
    ),
    "moduleCashRegisterDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Kasa hesapları",
    ),
    "moduleCashboxTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Kasa işlem föyü",
    ),
    "moduleCategoryDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Kategoriler",
    ),
    "moduleColorDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Renkler",
    ),
    "moduleColorGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Renk grupları",
    ),
    "moduleColorGroupDetailsCard": MessageLookupByLibrary.simpleMessage(
      "Renk grup detayları",
    ),
    "moduleColorMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Renk hareket föyü",
    ),
    "moduleConditionOfPurchase": MessageLookupByLibrary.simpleMessage(
      "Satın alma koşulu",
    ),
    "moduleConditionOfSale": MessageLookupByLibrary.simpleMessage(
      "Satış koşulu",
    ),
    "moduleConstruction": MessageLookupByLibrary.simpleMessage("İnşaat"),
    "moduleConsumableExitWarehouseDocument":
        MessageLookupByLibrary.simpleMessage("Malzeme tüketim çıkışı"),
    "moduleCountEntryWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Stok sayım girişi",
    ),
    "moduleCountExitWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Sayım düzeltmesi",
    ),
    "moduleCountingResultsSlip": MessageLookupByLibrary.simpleMessage(
      "Sayım sonuç girişi",
    ),
    "moduleCreditNote": MessageLookupByLibrary.simpleMessage("Alacak dekontu"),
    "moduleCrm": MessageLookupByLibrary.simpleMessage("CRM"),
    "moduleCustomerDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "İş ortakları",
    ),
    "moduleCustomerMainGroupDefinitionCard":
        MessageLookupByLibrary.simpleMessage("İş ortağı ana grupları"),
    "moduleCustomerSaleConditionLedger": MessageLookupByLibrary.simpleMessage(
      "Satış koşulları föyü",
    ),
    "moduleCustomerSubGroupDefinitionCard":
        MessageLookupByLibrary.simpleMessage("İş ortağı alt grupları"),
    "moduleCustomerTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "İş ortağı işlem föyü",
    ),
    "moduleCustomsDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Gümrük tanıtım kartı",
    ),
    "moduleDebitNote": MessageLookupByLibrary.simpleMessage("Borç dekontu"),
    "moduleDefinitionCards": MessageLookupByLibrary.simpleMessage(
      "Tanıtım kartları",
    ),
    "moduleDocuments": MessageLookupByLibrary.simpleMessage("Belgeler"),
    "moduleExpenseDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Giderler",
    ),
    "moduleExpenseMainGroupCard": MessageLookupByLibrary.simpleMessage(
      "Gider ana grupları",
    ),
    "moduleExpenseSubGroupCard": MessageLookupByLibrary.simpleMessage(
      "Gider alt grupları",
    ),
    "moduleExpenseTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Gider işlem föyü",
    ),
    "moduleFinancialManagement": MessageLookupByLibrary.simpleMessage(
      "Finans yönetimi",
    ),
    "moduleFixedAssetsDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Sabit kıymetler",
    ),
    "moduleFixedAssetsTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Sabit kıymet işlem föyü",
    ),
    "moduleForeignTrade": MessageLookupByLibrary.simpleMessage("Dış ticaret"),
    "moduleGeneralAccounting": MessageLookupByLibrary.simpleMessage(
      "Genel muhasebe",
    ),
    "moduleGeneralCustomerTransactionLedger":
        MessageLookupByLibrary.simpleMessage("Genel hesap işlem föyü"),
    "moduleGeneralPurposeTransferSlip": MessageLookupByLibrary.simpleMessage(
      "Genel transfer fişi",
    ),
    "moduleGeneralStockMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Genel stok hareket föyü",
    ),
    "moduleGivenOrder": MessageLookupByLibrary.simpleMessage(
      "Satın alma siparişi",
    ),
    "moduleGivenOrderLedger": MessageLookupByLibrary.simpleMessage(
      "Satın alma sipariş föyü",
    ),
    "moduleHumanResources": MessageLookupByLibrary.simpleMessage(
      "İnsan kaynakları",
    ),
    "moduleImportFilesDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "İçe aktarma dosyaları",
    ),
    "moduleIncomingBankTransfer": MessageLookupByLibrary.simpleMessage(
      "Gelen banka havalesi",
    ),
    "moduleInterWarehouseOrderDocument": MessageLookupByLibrary.simpleMessage(
      "Depolar arası transfer emri",
    ),
    "moduleInterWarehouseShippingDocument":
        MessageLookupByLibrary.simpleMessage("Depolar arası taşıma irsaliyesi"),
    "moduleInterWarehouseTransferDocument":
        MessageLookupByLibrary.simpleMessage(
          "Depolar arası transfer irsaliyesi",
        ),
    "moduleLedgers": MessageLookupByLibrary.simpleMessage("Defterler"),
    "moduleMainGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Ürün ana grupları",
    ),
    "moduleManufacturerDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Üreticiler",
    ),
    "moduleMovementGroupCard": MessageLookupByLibrary.simpleMessage(
      "Hareket grupları",
    ),
    "moduleOrganizationParameters": MessageLookupByLibrary.simpleMessage(
      "Organizasyon parametreleri",
    ),
    "moduleOutgoingBankTransfer": MessageLookupByLibrary.simpleMessage(
      "Giden banka havalesi",
    ),
    "modulePriceChangeVoucher": MessageLookupByLibrary.simpleMessage(
      "Fiyat değişiklik fişi",
    ),
    "modulePriceDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Fiyatlar",
    ),
    "modulePriceListDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Fiyat listeleri",
    ),
    "modulePrintSettings": MessageLookupByLibrary.simpleMessage(
      "Yazdırma ayarları",
    ),
    "modulePrivilegeDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Yetkiler",
    ),
    "moduleProductDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Ürünler",
    ),
    "moduleProductTransferSlip": MessageLookupByLibrary.simpleMessage(
      "Stok transfer fişi",
    ),
    "moduleProduction": MessageLookupByLibrary.simpleMessage("Üretim"),
    "moduleProjectDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Projeler",
    ),
    "moduleProjectTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Proje işlem föyü",
    ),
    "modulePurchaseConditionLedger": MessageLookupByLibrary.simpleMessage(
      "Satın alma koşulları föyü",
    ),
    "modulePurchaseInvoice": MessageLookupByLibrary.simpleMessage(
      "Satın alma faturası",
    ),
    "modulePurchaseOffer": MessageLookupByLibrary.simpleMessage(
      "Satın alma teklifi",
    ),
    "modulePurchaseOfferLedger": MessageLookupByLibrary.simpleMessage(
      "Satın alma teklifleri föyü",
    ),
    "modulePurchaseRequest": MessageLookupByLibrary.simpleMessage(
      "Satın alma talebi",
    ),
    "modulePurchaseRequestLedger": MessageLookupByLibrary.simpleMessage(
      "Satın alma talepleri föyü",
    ),
    "modulePurchaseReturnInvoice": MessageLookupByLibrary.simpleMessage(
      "Satın alma iade faturası",
    ),
    "modulePurchaseReturnRequest": MessageLookupByLibrary.simpleMessage(
      "Satın alma iade talebi",
    ),
    "modulePurchaseReturnWaybill": MessageLookupByLibrary.simpleMessage(
      "Satın alma iade irsaliyesi",
    ),
    "modulePurchaseWaybill": MessageLookupByLibrary.simpleMessage(
      "Satın alma irsaliyesi",
    ),
    "modulePurchasingManagement": MessageLookupByLibrary.simpleMessage(
      "Satın alma yönetimi",
    ),
    "moduleReceivedOrder": MessageLookupByLibrary.simpleMessage(
      "Satış siparişi",
    ),
    "moduleReceivedOrderLedger": MessageLookupByLibrary.simpleMessage(
      "Satış sipariş föyü",
    ),
    "moduleReportSetting": MessageLookupByLibrary.simpleMessage(
      "Rapor ayarları",
    ),
    "moduleReports": MessageLookupByLibrary.simpleMessage("Raporlar"),
    "moduleResponsibilityCenterDefinitionCard":
        MessageLookupByLibrary.simpleMessage("Sorumluluk merkezleri"),
    "moduleResponsibilityCenterTransactionLedger":
        MessageLookupByLibrary.simpleMessage("Sorumluluk merkezi işlem föyü"),
    "moduleRetailSales": MessageLookupByLibrary.simpleMessage(
      "Perakende satış",
    ),
    "moduleRoleDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Kullanıcı rolleri",
    ),
    "moduleSaleInvoice": MessageLookupByLibrary.simpleMessage("Satış faturası"),
    "moduleSaleOffer": MessageLookupByLibrary.simpleMessage("Satış teklifi"),
    "moduleSaleOfferLedger": MessageLookupByLibrary.simpleMessage(
      "Satış teklifleri föyü",
    ),
    "moduleSaleReturnInvoice": MessageLookupByLibrary.simpleMessage(
      "Satış iade faturası",
    ),
    "moduleSaleReturnWaybill": MessageLookupByLibrary.simpleMessage(
      "Satış iade irsaliyesi",
    ),
    "moduleSaleWaybill": MessageLookupByLibrary.simpleMessage(
      "Satış irsaliyesi",
    ),
    "moduleSalesManagement": MessageLookupByLibrary.simpleMessage(
      "Satış yönetimi",
    ),
    "moduleSalesReturnRequest": MessageLookupByLibrary.simpleMessage(
      "Satış iade talebi",
    ),
    "moduleSerialNumberDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Seri no tanıtım kartı",
    ),
    "moduleSerialNumberMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Seri no hareket föyü",
    ),
    "moduleService": MessageLookupByLibrary.simpleMessage("Hizmet"),
    "moduleServiceDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Hizmetler",
    ),
    "moduleServiceExpenseManagement": MessageLookupByLibrary.simpleMessage(
      "Hizmet ve Gider yönetimi",
    ),
    "moduleServiceMainGroupCard": MessageLookupByLibrary.simpleMessage(
      "Hizmet ana grupları",
    ),
    "moduleServicePurchaseContract": MessageLookupByLibrary.simpleMessage(
      "Hizmet satın alma sözleşmesi",
    ),
    "moduleServiceRecipe": MessageLookupByLibrary.simpleMessage(
      "Hizmet reçetesi",
    ),
    "moduleServiceSalesContract": MessageLookupByLibrary.simpleMessage(
      "Hizmet satış sözleşmesi",
    ),
    "moduleServiceSubGroupCard": MessageLookupByLibrary.simpleMessage(
      "Hizmet alt grupları",
    ),
    "moduleServiceTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Hizmet işlem föyü",
    ),
    "moduleSettings": MessageLookupByLibrary.simpleMessage("Ayarlar"),
    "moduleShelfDefinitionCard": MessageLookupByLibrary.simpleMessage("Raflar"),
    "moduleSizeDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Bedenler",
    ),
    "moduleSizeGroupCard": MessageLookupByLibrary.simpleMessage(
      "Beden grupları",
    ),
    "moduleSizeGroupDetailCard": MessageLookupByLibrary.simpleMessage(
      "Beden grup detayları",
    ),
    "moduleSizeMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Beden hareket föyü",
    ),
    "moduleStockCountResultsLedger": MessageLookupByLibrary.simpleMessage(
      "Stok sayım sonuç föyü",
    ),
    "moduleStockManagement": MessageLookupByLibrary.simpleMessage(
      "Stok yönetimi",
    ),
    "moduleStockMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Stok hareket föyü",
    ),
    "moduleStoreBranchDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Şubeler",
    ),
    "moduleSubGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Ürün alt grupları",
    ),
    "moduleSystemSettings": MessageLookupByLibrary.simpleMessage(
      "Sistem ayarları",
    ),
    "moduleTaxDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Vergi tanıtım kartı",
    ),
    "moduleTransferEntryWarehouseDocument":
        MessageLookupByLibrary.simpleMessage("Açılış stok girişi"),
    "moduleTransferExitWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Açılış stok çıkışı",
    ),
    "moduleUnitDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Birimler",
    ),
    "moduleUserDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Kullanıcılar",
    ),
    "moduleUserGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Kullanıcı grupları",
    ),
    "moduleWarehouseDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Depolar",
    ),
    "moduleWorkflow": MessageLookupByLibrary.simpleMessage("İş akışı"),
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
