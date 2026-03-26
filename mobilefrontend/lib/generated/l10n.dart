// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Flutter Demo application`
  String get appTitle {
    return Intl.message(
      'Flutter Demo application',
      name: 'appTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose the language`
  String get chooseTheLanguage {
    return Intl.message(
      'Choose the language',
      name: 'chooseTheLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Remember me`
  String get rememberMe {
    return Intl.message('Remember me', name: 'rememberMe', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Domain`
  String get domain {
    return Intl.message('Domain', name: 'domain', desc: '', args: []);
  }

  /// `Log In`
  String get logIn {
    return Intl.message('Log In', name: 'logIn', desc: '', args: []);
  }

  /// `Don’t have an account?`
  String get dontHaveAnAccount {
    return Intl.message(
      'Don’t have an account?',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Your password`
  String get yourPassword {
    return Intl.message(
      'Your password',
      name: 'yourPassword',
      desc: '',
      args: [],
    );
  }

  /// `By continuing, you agree to the Terms and Conditions and Privacy Policy.`
  String get termsPolicy {
    return Intl.message(
      'By continuing, you agree to the Terms and Conditions and Privacy Policy.',
      name: 'termsPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions`
  String get termsAndConditions {
    return Intl.message(
      'Terms and Conditions',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Domain or IP`
  String get domainOrIp {
    return Intl.message('Domain or IP', name: 'domainOrIp', desc: '', args: []);
  }

  /// `Password Recovery`
  String get passwordRecovery {
    return Intl.message(
      'Password Recovery',
      name: 'passwordRecovery',
      desc: '',
      args: [],
    );
  }

  /// `Reset password`
  String get resetPassword {
    return Intl.message(
      'Reset password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please ensure the email entered is valid`
  String get emailInvalid {
    return Intl.message(
      'Please ensure the email entered is valid',
      name: 'emailInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Field is required`
  String get fieldIsRequired {
    return Intl.message(
      'Field is required',
      name: 'fieldIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `Password must include letters and numbers`
  String get passwordRequirementLettersNumbers {
    return Intl.message(
      'Password must include letters and numbers',
      name: 'passwordRequirementLettersNumbers',
      desc: '',
      args: [],
    );
  }

  /// `Must be at least {minLength} characters`
  String mustBeAtLeastMinlengthCharacters(Object minLength) {
    return Intl.message(
      'Must be at least $minLength characters',
      name: 'mustBeAtLeastMinlengthCharacters',
      desc: 'Minimum length for password',
      args: [minLength],
    );
  }

  /// `Must be at most {maxLength} characters`
  String mustBeAtMostMaxlengthCharacters(Object maxLength) {
    return Intl.message(
      'Must be at most $maxLength characters',
      name: 'mustBeAtMostMaxlengthCharacters',
      desc: 'Maximum length for password',
      args: [maxLength],
    );
  }

  /// `Confirmation`
  String get confirmation {
    return Intl.message(
      'Confirmation',
      name: 'confirmation',
      desc: '',
      args: [],
    );
  }

  /// `The email has been sent to {email}. Please follow the link in the email to set a new password.`
  String emailHasBeenSent(Object email) {
    return Intl.message(
      'The email has been sent to $email. Please follow the link in the email to set a new password.',
      name: 'emailHasBeenSent',
      desc: 'Message indicating that an email has been sent for password reset',
      args: [email],
    );
  }

  /// `Complete`
  String get complete {
    return Intl.message('Complete', name: 'complete', desc: '', args: []);
  }

  /// `Create`
  String get create {
    return Intl.message('Create', name: 'create', desc: '', args: []);
  }

  /// `Company Name`
  String get companyName {
    return Intl.message(
      'Company Name',
      name: 'companyName',
      desc: '',
      args: [],
    );
  }

  /// `Your Name`
  String get yourName {
    return Intl.message('Your Name', name: 'yourName', desc: '', args: []);
  }

  /// `Repeat Password`
  String get repeatPassword {
    return Intl.message(
      'Repeat Password',
      name: 'repeatPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `A verification code was sent to {email}. Please enter it to continue`
  String verifyCodeWasSentToEmail(Object email) {
    return Intl.message(
      'A verification code was sent to $email. Please enter it to continue',
      name: 'verifyCodeWasSentToEmail',
      desc: 'Shown after sending a verification code to the user\'s email.',
      args: [email],
    );
  }

  /// `Parameters`
  String get parameters {
    return Intl.message('Parameters', name: 'parameters', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `Appearance`
  String get appAppearance {
    return Intl.message(
      'Appearance',
      name: 'appAppearance',
      desc: '',
      args: [],
    );
  }

  /// `Theme Mode`
  String get chooseThemeMode {
    return Intl.message(
      'Theme Mode',
      name: 'chooseThemeMode',
      desc: '',
      args: [],
    );
  }

  /// `Organization Color`
  String get organizationColor {
    return Intl.message(
      'Organization Color',
      name: 'organizationColor',
      desc: '',
      args: [],
    );
  }

  /// `Text size`
  String get textSize {
    return Intl.message('Text size', name: 'textSize', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `Modules`
  String get modules {
    return Intl.message('Modules', name: 'modules', desc: '', args: []);
  }

  /// `Stock management`
  String get moduleStockManagement {
    return Intl.message(
      'Stock management',
      name: 'moduleStockManagement',
      desc: '',
      args: [],
    );
  }

  /// `Sales management`
  String get moduleSalesManagement {
    return Intl.message(
      'Sales management',
      name: 'moduleSalesManagement',
      desc: '',
      args: [],
    );
  }

  /// `Purchasing management`
  String get modulePurchasingManagement {
    return Intl.message(
      'Purchasing management',
      name: 'modulePurchasingManagement',
      desc: '',
      args: [],
    );
  }

  /// `Financial management`
  String get moduleFinancialManagement {
    return Intl.message(
      'Financial management',
      name: 'moduleFinancialManagement',
      desc: '',
      args: [],
    );
  }

  /// `Service & Expense management`
  String get moduleServiceExpenseManagement {
    return Intl.message(
      'Service & Expense management',
      name: 'moduleServiceExpenseManagement',
      desc: '',
      args: [],
    );
  }

  /// `Foreign trade`
  String get moduleForeignTrade {
    return Intl.message(
      'Foreign trade',
      name: 'moduleForeignTrade',
      desc: '',
      args: [],
    );
  }

  /// `Production`
  String get moduleProduction {
    return Intl.message(
      'Production',
      name: 'moduleProduction',
      desc: '',
      args: [],
    );
  }

  /// `General accounting`
  String get moduleGeneralAccounting {
    return Intl.message(
      'General accounting',
      name: 'moduleGeneralAccounting',
      desc: '',
      args: [],
    );
  }

  /// `Human resources`
  String get moduleHumanResources {
    return Intl.message(
      'Human resources',
      name: 'moduleHumanResources',
      desc: '',
      args: [],
    );
  }

  /// `Retail sales`
  String get moduleRetailSales {
    return Intl.message(
      'Retail sales',
      name: 'moduleRetailSales',
      desc: '',
      args: [],
    );
  }

  /// `Service`
  String get moduleService {
    return Intl.message('Service', name: 'moduleService', desc: '', args: []);
  }

  /// `Construction`
  String get moduleConstruction {
    return Intl.message(
      'Construction',
      name: 'moduleConstruction',
      desc: '',
      args: [],
    );
  }

  /// `CRM`
  String get moduleCrm {
    return Intl.message('CRM', name: 'moduleCrm', desc: '', args: []);
  }

  /// `Workflow`
  String get moduleWorkflow {
    return Intl.message('Workflow', name: 'moduleWorkflow', desc: '', args: []);
  }

  /// `Reports`
  String get moduleReports {
    return Intl.message('Reports', name: 'moduleReports', desc: '', args: []);
  }

  /// `Settings`
  String get moduleSettings {
    return Intl.message('Settings', name: 'moduleSettings', desc: '', args: []);
  }

  /// `Definition cards`
  String get moduleDefinitionCards {
    return Intl.message(
      'Definition cards',
      name: 'moduleDefinitionCards',
      desc: '',
      args: [],
    );
  }

  /// `Products`
  String get moduleProductDefinitionCard {
    return Intl.message(
      'Products',
      name: 'moduleProductDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Colors`
  String get moduleColorDefinitionCard {
    return Intl.message(
      'Colors',
      name: 'moduleColorDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Colors groups`
  String get moduleColorGroupDefinitionCard {
    return Intl.message(
      'Colors groups',
      name: 'moduleColorGroupDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Colors group details`
  String get moduleColorGroupDetailsCard {
    return Intl.message(
      'Colors group details',
      name: 'moduleColorGroupDetailsCard',
      desc: '',
      args: [],
    );
  }

  /// `Units`
  String get moduleUnitDefinitionCard {
    return Intl.message(
      'Units',
      name: 'moduleUnitDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Sizes`
  String get moduleSizeDefinitionCard {
    return Intl.message(
      'Sizes',
      name: 'moduleSizeDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Sizes groups`
  String get moduleSizeGroupCard {
    return Intl.message(
      'Sizes groups',
      name: 'moduleSizeGroupCard',
      desc: '',
      args: [],
    );
  }

  /// `Sizes group details`
  String get moduleSizeGroupDetailCard {
    return Intl.message(
      'Sizes group details',
      name: 'moduleSizeGroupDetailCard',
      desc: '',
      args: [],
    );
  }

  /// `Price lists`
  String get modulePriceListDefinitionCard {
    return Intl.message(
      'Price lists',
      name: 'modulePriceListDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Prices`
  String get modulePriceDefinitionCard {
    return Intl.message(
      'Prices',
      name: 'modulePriceDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Barcodes`
  String get moduleBarcodeDefinitionCard {
    return Intl.message(
      'Barcodes',
      name: 'moduleBarcodeDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Warehouses`
  String get moduleWarehouseDefinitionCard {
    return Intl.message(
      'Warehouses',
      name: 'moduleWarehouseDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Products main groups`
  String get moduleMainGroupDefinitionCard {
    return Intl.message(
      'Products main groups',
      name: 'moduleMainGroupDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Products sub groups`
  String get moduleSubGroupDefinitionCard {
    return Intl.message(
      'Products sub groups',
      name: 'moduleSubGroupDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get moduleCategoryDefinitionCard {
    return Intl.message(
      'Categories',
      name: 'moduleCategoryDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Brand-models`
  String get moduleBrandModelDefinitionCard {
    return Intl.message(
      'Brand-models',
      name: 'moduleBrandModelDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Manufacturers`
  String get moduleManufacturerDefinitionCard {
    return Intl.message(
      'Manufacturers',
      name: 'moduleManufacturerDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Shelves`
  String get moduleShelfDefinitionCard {
    return Intl.message(
      'Shelves',
      name: 'moduleShelfDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Documents`
  String get moduleDocuments {
    return Intl.message(
      'Documents',
      name: 'moduleDocuments',
      desc: '',
      args: [],
    );
  }

  /// `Opening stock receipt`
  String get moduleTransferEntryWarehouseDocument {
    return Intl.message(
      'Opening stock receipt',
      name: 'moduleTransferEntryWarehouseDocument',
      desc: '',
      args: [],
    );
  }

  /// `Stock count entry`
  String get moduleCountEntryWarehouseDocument {
    return Intl.message(
      'Stock count entry',
      name: 'moduleCountEntryWarehouseDocument',
      desc: '',
      args: [],
    );
  }

  /// `Opening stock ıssue`
  String get moduleTransferExitWarehouseDocument {
    return Intl.message(
      'Opening stock ıssue',
      name: 'moduleTransferExitWarehouseDocument',
      desc: '',
      args: [],
    );
  }

  /// `Stock count adjustment`
  String get moduleCountExitWarehouseDocument {
    return Intl.message(
      'Stock count adjustment',
      name: 'moduleCountExitWarehouseDocument',
      desc: '',
      args: [],
    );
  }

  /// `Material consumption ıssue`
  String get moduleConsumableExitWarehouseDocument {
    return Intl.message(
      'Material consumption ıssue',
      name: 'moduleConsumableExitWarehouseDocument',
      desc: '',
      args: [],
    );
  }

  /// `Inter-warehouse transfer note`
  String get moduleInterWarehouseTransferDocument {
    return Intl.message(
      'Inter-warehouse transfer note',
      name: 'moduleInterWarehouseTransferDocument',
      desc: '',
      args: [],
    );
  }

  /// `Inter-warehouse transport note`
  String get moduleInterWarehouseShippingDocument {
    return Intl.message(
      'Inter-warehouse transport note',
      name: 'moduleInterWarehouseShippingDocument',
      desc: '',
      args: [],
    );
  }

  /// `Inter-warehouse transfer order`
  String get moduleInterWarehouseOrderDocument {
    return Intl.message(
      'Inter-warehouse transfer order',
      name: 'moduleInterWarehouseOrderDocument',
      desc: '',
      args: [],
    );
  }

  /// `Stock transfer voucher`
  String get moduleProductTransferSlip {
    return Intl.message(
      'Stock transfer voucher',
      name: 'moduleProductTransferSlip',
      desc: '',
      args: [],
    );
  }

  /// `Stock count result entry`
  String get moduleCountingResultsSlip {
    return Intl.message(
      'Stock count result entry',
      name: 'moduleCountingResultsSlip',
      desc: '',
      args: [],
    );
  }

  /// `Business partners`
  String get moduleCustomerDefinitionCard {
    return Intl.message(
      'Business partners',
      name: 'moduleCustomerDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Customs definition card`
  String get moduleCustomsDefinitionCard {
    return Intl.message(
      'Customs definition card',
      name: 'moduleCustomsDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Business partners main groups`
  String get moduleCustomerMainGroupDefinitionCard {
    return Intl.message(
      'Business partners main groups',
      name: 'moduleCustomerMainGroupDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Business partners sub groups`
  String get moduleCustomerSubGroupDefinitionCard {
    return Intl.message(
      'Business partners sub groups',
      name: 'moduleCustomerSubGroupDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Addresses`
  String get moduleAddressDefinitionCard {
    return Intl.message(
      'Addresses',
      name: 'moduleAddressDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Areas`
  String get moduleAreaDefinitionCard {
    return Intl.message(
      'Areas',
      name: 'moduleAreaDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Branches`
  String get moduleStoreBranchDefinitionCard {
    return Intl.message(
      'Branches',
      name: 'moduleStoreBranchDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Responsibility centers`
  String get moduleResponsibilityCenterDefinitionCard {
    return Intl.message(
      'Responsibility centers',
      name: 'moduleResponsibilityCenterDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Projects`
  String get moduleProjectDefinitionCard {
    return Intl.message(
      'Projects',
      name: 'moduleProjectDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Sale order`
  String get moduleReceivedOrder {
    return Intl.message(
      'Sale order',
      name: 'moduleReceivedOrder',
      desc: '',
      args: [],
    );
  }

  /// `Sale delivery note`
  String get moduleSaleWaybill {
    return Intl.message(
      'Sale delivery note',
      name: 'moduleSaleWaybill',
      desc: '',
      args: [],
    );
  }

  /// `Sale ınvoice`
  String get moduleSaleInvoice {
    return Intl.message(
      'Sale ınvoice',
      name: 'moduleSaleInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Sale offer`
  String get moduleSaleOffer {
    return Intl.message(
      'Sale offer',
      name: 'moduleSaleOffer',
      desc: '',
      args: [],
    );
  }

  /// `Sale return request`
  String get moduleSalesReturnRequest {
    return Intl.message(
      'Sale return request',
      name: 'moduleSalesReturnRequest',
      desc: '',
      args: [],
    );
  }

  /// `Sale condition`
  String get moduleConditionOfSale {
    return Intl.message(
      'Sale condition',
      name: 'moduleConditionOfSale',
      desc: '',
      args: [],
    );
  }

  /// `Sale return delivery note`
  String get moduleSaleReturnWaybill {
    return Intl.message(
      'Sale return delivery note',
      name: 'moduleSaleReturnWaybill',
      desc: '',
      args: [],
    );
  }

  /// `Sale return ınvoice`
  String get moduleSaleReturnInvoice {
    return Intl.message(
      'Sale return ınvoice',
      name: 'moduleSaleReturnInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Price change voucher`
  String get modulePriceChangeVoucher {
    return Intl.message(
      'Price change voucher',
      name: 'modulePriceChangeVoucher',
      desc: '',
      args: [],
    );
  }

  /// `Purchase order`
  String get moduleGivenOrder {
    return Intl.message(
      'Purchase order',
      name: 'moduleGivenOrder',
      desc: '',
      args: [],
    );
  }

  /// `Purchase receipt note`
  String get modulePurchaseWaybill {
    return Intl.message(
      'Purchase receipt note',
      name: 'modulePurchaseWaybill',
      desc: '',
      args: [],
    );
  }

  /// `Purchase ınvoice`
  String get modulePurchaseInvoice {
    return Intl.message(
      'Purchase ınvoice',
      name: 'modulePurchaseInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Purchase request`
  String get modulePurchaseRequest {
    return Intl.message(
      'Purchase request',
      name: 'modulePurchaseRequest',
      desc: '',
      args: [],
    );
  }

  /// `Purchase offer`
  String get modulePurchaseOffer {
    return Intl.message(
      'Purchase offer',
      name: 'modulePurchaseOffer',
      desc: '',
      args: [],
    );
  }

  /// `Purchase return request`
  String get modulePurchaseReturnRequest {
    return Intl.message(
      'Purchase return request',
      name: 'modulePurchaseReturnRequest',
      desc: '',
      args: [],
    );
  }

  /// `Purchase condition`
  String get moduleConditionOfPurchase {
    return Intl.message(
      'Purchase condition',
      name: 'moduleConditionOfPurchase',
      desc: '',
      args: [],
    );
  }

  /// `Purchase return delivery note`
  String get modulePurchaseReturnWaybill {
    return Intl.message(
      'Purchase return delivery note',
      name: 'modulePurchaseReturnWaybill',
      desc: '',
      args: [],
    );
  }

  /// `Purchase return ınvoice`
  String get modulePurchaseReturnInvoice {
    return Intl.message(
      'Purchase return ınvoice',
      name: 'modulePurchaseReturnInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Cash accounts`
  String get moduleCashRegisterDefinitionCard {
    return Intl.message(
      'Cash accounts',
      name: 'moduleCashRegisterDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Bank accounts`
  String get moduleBankDefinitionCard {
    return Intl.message(
      'Bank accounts',
      name: 'moduleBankDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Fixed assets`
  String get moduleFixedAssetsDefinitionCard {
    return Intl.message(
      'Fixed assets',
      name: 'moduleFixedAssetsDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Cash receipt voucher`
  String get moduleCashIncome {
    return Intl.message(
      'Cash receipt voucher',
      name: 'moduleCashIncome',
      desc: '',
      args: [],
    );
  }

  /// `Cash payment voucher`
  String get moduleCashPayment {
    return Intl.message(
      'Cash payment voucher',
      name: 'moduleCashPayment',
      desc: '',
      args: [],
    );
  }

  /// `Incoming bank transfer`
  String get moduleIncomingBankTransfer {
    return Intl.message(
      'Incoming bank transfer',
      name: 'moduleIncomingBankTransfer',
      desc: '',
      args: [],
    );
  }

  /// `Outgoing bank transfer`
  String get moduleOutgoingBankTransfer {
    return Intl.message(
      'Outgoing bank transfer',
      name: 'moduleOutgoingBankTransfer',
      desc: '',
      args: [],
    );
  }

  /// `Account opening voucher`
  String get moduleAccountOpeningSlip {
    return Intl.message(
      'Account opening voucher',
      name: 'moduleAccountOpeningSlip',
      desc: '',
      args: [],
    );
  }

  /// `Debit note`
  String get moduleDebitNote {
    return Intl.message(
      'Debit note',
      name: 'moduleDebitNote',
      desc: '',
      args: [],
    );
  }

  /// `Credit note`
  String get moduleCreditNote {
    return Intl.message(
      'Credit note',
      name: 'moduleCreditNote',
      desc: '',
      args: [],
    );
  }

  /// `General transfer voucher`
  String get moduleGeneralPurposeTransferSlip {
    return Intl.message(
      'General transfer voucher',
      name: 'moduleGeneralPurposeTransferSlip',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get moduleServiceDefinitionCard {
    return Intl.message(
      'Services',
      name: 'moduleServiceDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Services main groups`
  String get moduleServiceMainGroupCard {
    return Intl.message(
      'Services main groups',
      name: 'moduleServiceMainGroupCard',
      desc: '',
      args: [],
    );
  }

  /// `Services sub groups`
  String get moduleServiceSubGroupCard {
    return Intl.message(
      'Services sub groups',
      name: 'moduleServiceSubGroupCard',
      desc: '',
      args: [],
    );
  }

  /// `Expenses`
  String get moduleExpenseDefinitionCard {
    return Intl.message(
      'Expenses',
      name: 'moduleExpenseDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Expenses main groups`
  String get moduleExpenseMainGroupCard {
    return Intl.message(
      'Expenses main groups',
      name: 'moduleExpenseMainGroupCard',
      desc: '',
      args: [],
    );
  }

  /// `Movement groups`
  String get moduleMovementGroupCard {
    return Intl.message(
      'Movement groups',
      name: 'moduleMovementGroupCard',
      desc: '',
      args: [],
    );
  }

  /// `Expenses sub groups`
  String get moduleExpenseSubGroupCard {
    return Intl.message(
      'Expenses sub groups',
      name: 'moduleExpenseSubGroupCard',
      desc: '',
      args: [],
    );
  }

  /// `Service recipe`
  String get moduleServiceRecipe {
    return Intl.message(
      'Service recipe',
      name: 'moduleServiceRecipe',
      desc: '',
      args: [],
    );
  }

  /// `Service sales contract`
  String get moduleServiceSalesContract {
    return Intl.message(
      'Service sales contract',
      name: 'moduleServiceSalesContract',
      desc: '',
      args: [],
    );
  }

  /// `Service purchase contract`
  String get moduleServicePurchaseContract {
    return Intl.message(
      'Service purchase contract',
      name: 'moduleServicePurchaseContract',
      desc: '',
      args: [],
    );
  }

  /// `Ledgers`
  String get moduleLedgers {
    return Intl.message('Ledgers', name: 'moduleLedgers', desc: '', args: []);
  }

  /// `Stock movement ledger`
  String get moduleStockMovementLedger {
    return Intl.message(
      'Stock movement ledger',
      name: 'moduleStockMovementLedger',
      desc: '',
      args: [],
    );
  }

  /// `Stock count results ledger`
  String get moduleStockCountResultsLedger {
    return Intl.message(
      'Stock count results ledger',
      name: 'moduleStockCountResultsLedger',
      desc: '',
      args: [],
    );
  }

  /// `Serial number movement ledger`
  String get moduleSerialNumberMovementLedger {
    return Intl.message(
      'Serial number movement ledger',
      name: 'moduleSerialNumberMovementLedger',
      desc: '',
      args: [],
    );
  }

  /// `Serial number definition card`
  String get moduleSerialNumberDefinitionCard {
    return Intl.message(
      'Serial number definition card',
      name: 'moduleSerialNumberDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Color movement ledger`
  String get moduleColorMovementLedger {
    return Intl.message(
      'Color movement ledger',
      name: 'moduleColorMovementLedger',
      desc: '',
      args: [],
    );
  }

  /// `Size movement ledger`
  String get moduleSizeMovementLedger {
    return Intl.message(
      'Size movement ledger',
      name: 'moduleSizeMovementLedger',
      desc: '',
      args: [],
    );
  }

  /// `Batch movement ledger`
  String get moduleBatchMovementLedger {
    return Intl.message(
      'Batch movement ledger',
      name: 'moduleBatchMovementLedger',
      desc: '',
      args: [],
    );
  }

  /// `General stock movement ledger`
  String get moduleGeneralStockMovementLedger {
    return Intl.message(
      'General stock movement ledger',
      name: 'moduleGeneralStockMovementLedger',
      desc: '',
      args: [],
    );
  }

  /// `Business partners transaction ledger`
  String get moduleCustomerTransactionLedger {
    return Intl.message(
      'Business partners transaction ledger',
      name: 'moduleCustomerTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `General account transaction ledger`
  String get moduleGeneralCustomerTransactionLedger {
    return Intl.message(
      'General account transaction ledger',
      name: 'moduleGeneralCustomerTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Sale order ledger`
  String get moduleReceivedOrderLedger {
    return Intl.message(
      'Sale order ledger',
      name: 'moduleReceivedOrderLedger',
      desc: '',
      args: [],
    );
  }

  /// `Sale condition ledger`
  String get moduleCustomerSaleConditionLedger {
    return Intl.message(
      'Sale condition ledger',
      name: 'moduleCustomerSaleConditionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Sale offer ledger`
  String get moduleSaleOfferLedger {
    return Intl.message(
      'Sale offer ledger',
      name: 'moduleSaleOfferLedger',
      desc: '',
      args: [],
    );
  }

  /// `Purchase order ledger`
  String get moduleGivenOrderLedger {
    return Intl.message(
      'Purchase order ledger',
      name: 'moduleGivenOrderLedger',
      desc: '',
      args: [],
    );
  }

  /// `Purchase condition ledger`
  String get modulePurchaseConditionLedger {
    return Intl.message(
      'Purchase condition ledger',
      name: 'modulePurchaseConditionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Purchase offer ledger`
  String get modulePurchaseOfferLedger {
    return Intl.message(
      'Purchase offer ledger',
      name: 'modulePurchaseOfferLedger',
      desc: '',
      args: [],
    );
  }

  /// `Purchase request ledger`
  String get modulePurchaseRequestLedger {
    return Intl.message(
      'Purchase request ledger',
      name: 'modulePurchaseRequestLedger',
      desc: '',
      args: [],
    );
  }

  /// `Cash account transaction ledger`
  String get moduleCashboxTransactionLedger {
    return Intl.message(
      'Cash account transaction ledger',
      name: 'moduleCashboxTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Bank transaction ledger`
  String get moduleBankTransactionLedger {
    return Intl.message(
      'Bank transaction ledger',
      name: 'moduleBankTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Responsibility center transaction ledger`
  String get moduleResponsibilityCenterTransactionLedger {
    return Intl.message(
      'Responsibility center transaction ledger',
      name: 'moduleResponsibilityCenterTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Project transaction ledger`
  String get moduleProjectTransactionLedger {
    return Intl.message(
      'Project transaction ledger',
      name: 'moduleProjectTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Service transaction ledger`
  String get moduleServiceTransactionLedger {
    return Intl.message(
      'Service transaction ledger',
      name: 'moduleServiceTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Expense transaction ledger`
  String get moduleExpenseTransactionLedger {
    return Intl.message(
      'Expense transaction ledger',
      name: 'moduleExpenseTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Fixed asset transaction ledger`
  String get moduleFixedAssetsTransactionLedger {
    return Intl.message(
      'Fixed asset transaction ledger',
      name: 'moduleFixedAssetsTransactionLedger',
      desc: '',
      args: [],
    );
  }

  /// `Import  files`
  String get moduleImportFilesDefinitionCard {
    return Intl.message(
      'Import  files',
      name: 'moduleImportFilesDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Users`
  String get moduleUserDefinitionCard {
    return Intl.message(
      'Users',
      name: 'moduleUserDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Users roles`
  String get moduleRoleDefinitionCard {
    return Intl.message(
      'Users roles',
      name: 'moduleRoleDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Users groups`
  String get moduleUserGroupDefinitionCard {
    return Intl.message(
      'Users groups',
      name: 'moduleUserGroupDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Privileges`
  String get modulePrivilegeDefinitionCard {
    return Intl.message(
      'Privileges',
      name: 'modulePrivilegeDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Tax definition card`
  String get moduleTaxDefinitionCard {
    return Intl.message(
      'Tax definition card',
      name: 'moduleTaxDefinitionCard',
      desc: '',
      args: [],
    );
  }

  /// `Organization parameters`
  String get moduleOrganizationParameters {
    return Intl.message(
      'Organization parameters',
      name: 'moduleOrganizationParameters',
      desc: '',
      args: [],
    );
  }

  /// `System settings`
  String get moduleSystemSettings {
    return Intl.message(
      'System settings',
      name: 'moduleSystemSettings',
      desc: '',
      args: [],
    );
  }

  /// `Report settings`
  String get moduleReportSetting {
    return Intl.message(
      'Report settings',
      name: 'moduleReportSetting',
      desc: '',
      args: [],
    );
  }

  /// `Print settings`
  String get modulePrintSettings {
    return Intl.message(
      'Print settings',
      name: 'modulePrintSettings',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'az'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'tr'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
