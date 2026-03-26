// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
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
  String get localeName => 'ru';

  static String m0(email) =>
      "Письмо отправлено на ${email}. Перейдите по ссылке в письме, чтобы установить новый пароль.";

  static String m1(minLength) => "Должно быть не менее ${minLength} символов";

  static String m2(maxLength) => "Должно быть не более ${maxLength} символов";

  static String m3(email) =>
      "Код подтверждения был отправлен на ${email}. Пожалуйста, введите его, чтобы продолжить";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appAppearance": MessageLookupByLibrary.simpleMessage("Оформление"),
    "appTitle": MessageLookupByLibrary.simpleMessage("Flutter Demo Приложение"),
    "chooseTheLanguage": MessageLookupByLibrary.simpleMessage("Выберите язык"),
    "chooseThemeMode": MessageLookupByLibrary.simpleMessage("Режим темы"),
    "companyName": MessageLookupByLibrary.simpleMessage("Название компании"),
    "complete": MessageLookupByLibrary.simpleMessage("Завершить"),
    "confirmation": MessageLookupByLibrary.simpleMessage("Подтверждение"),
    "create": MessageLookupByLibrary.simpleMessage("Создать"),
    "dark": MessageLookupByLibrary.simpleMessage("Тёмная"),
    "domain": MessageLookupByLibrary.simpleMessage("Домен"),
    "domainOrIp": MessageLookupByLibrary.simpleMessage("Домен или IP-адрес"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage("Нет аккаунта?"),
    "email": MessageLookupByLibrary.simpleMessage("Почта"),
    "emailHasBeenSent": m0,
    "emailInvalid": MessageLookupByLibrary.simpleMessage(
      "Убедитесь, что введенный адрес электронной почты действителен",
    ),
    "fieldIsRequired": MessageLookupByLibrary.simpleMessage(
      "Обязательное поле",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Забыли пароль?"),
    "light": MessageLookupByLibrary.simpleMessage("Светлая"),
    "logIn": MessageLookupByLibrary.simpleMessage("Войти"),
    "moduleAccountOpeningSlip": MessageLookupByLibrary.simpleMessage(
      "Ордер открытия счёта",
    ),
    "moduleAddressDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Адреса",
    ),
    "moduleAreaDefinitionCard": MessageLookupByLibrary.simpleMessage("Районы"),
    "moduleBankDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Банковские счета",
    ),
    "moduleBankTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал банковских операций",
    ),
    "moduleBarcodeDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Штрихкоды",
    ),
    "moduleBatchMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал движения партий",
    ),
    "moduleBrandModelDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Бренды-модели",
    ),
    "moduleCashIncome": MessageLookupByLibrary.simpleMessage(
      "Приходный кассовый ордер",
    ),
    "moduleCashPayment": MessageLookupByLibrary.simpleMessage(
      "Расходный кассовый ордер",
    ),
    "moduleCashRegisterDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Кассовые счета",
    ),
    "moduleCashboxTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал кассовых операций",
    ),
    "moduleCategoryDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Категории",
    ),
    "moduleColorDefinitionCard": MessageLookupByLibrary.simpleMessage("Цвета"),
    "moduleColorGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Группы цветов",
    ),
    "moduleColorGroupDetailsCard": MessageLookupByLibrary.simpleMessage(
      "Детали группы цветов",
    ),
    "moduleColorMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал движения цветов",
    ),
    "moduleConditionOfPurchase": MessageLookupByLibrary.simpleMessage(
      "Условия закупки",
    ),
    "moduleConditionOfSale": MessageLookupByLibrary.simpleMessage(
      "Условия продажи",
    ),
    "moduleConstruction": MessageLookupByLibrary.simpleMessage("Строительство"),
    "moduleConsumableExitWarehouseDocument":
        MessageLookupByLibrary.simpleMessage("Списание материалов"),
    "moduleCountEntryWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Ввод инвентаризации",
    ),
    "moduleCountExitWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Корректировка инвентаризации",
    ),
    "moduleCountingResultsSlip": MessageLookupByLibrary.simpleMessage(
      "Ввод результатов инвентаризации",
    ),
    "moduleCreditNote": MessageLookupByLibrary.simpleMessage("Кредитовая нота"),
    "moduleCrm": MessageLookupByLibrary.simpleMessage("CRM"),
    "moduleCustomerDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Контрагенты",
    ),
    "moduleCustomerMainGroupDefinitionCard":
        MessageLookupByLibrary.simpleMessage("Основные группы контрагентов"),
    "moduleCustomerSaleConditionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал условий продажи",
    ),
    "moduleCustomerSubGroupDefinitionCard":
        MessageLookupByLibrary.simpleMessage("Подгруппы контрагентов"),
    "moduleCustomerTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал операций контрагентов",
    ),
    "moduleCustomsDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Таможенная карточка",
    ),
    "moduleDebitNote": MessageLookupByLibrary.simpleMessage("Дебетовая нота"),
    "moduleDefinitionCards": MessageLookupByLibrary.simpleMessage(
      "Карточки определений",
    ),
    "moduleDocuments": MessageLookupByLibrary.simpleMessage("Документы"),
    "moduleExpenseDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Расходы",
    ),
    "moduleExpenseMainGroupCard": MessageLookupByLibrary.simpleMessage(
      "Основные группы расходов",
    ),
    "moduleExpenseSubGroupCard": MessageLookupByLibrary.simpleMessage(
      "Подгруппы расходов",
    ),
    "moduleExpenseTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал расходных операций",
    ),
    "moduleFinancialManagement": MessageLookupByLibrary.simpleMessage(
      "Финансовое управление",
    ),
    "moduleFixedAssetsDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Основные средства",
    ),
    "moduleFixedAssetsTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал операций основных средств",
    ),
    "moduleForeignTrade": MessageLookupByLibrary.simpleMessage(
      "Внешняя торговля",
    ),
    "moduleGeneralAccounting": MessageLookupByLibrary.simpleMessage(
      "Общая бухгалтерия",
    ),
    "moduleGeneralCustomerTransactionLedger":
        MessageLookupByLibrary.simpleMessage("Журнал операций общего счёта"),
    "moduleGeneralPurposeTransferSlip": MessageLookupByLibrary.simpleMessage(
      "Общий ордер",
    ),
    "moduleGeneralStockMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Общий журнал складских движений",
    ),
    "moduleGivenOrder": MessageLookupByLibrary.simpleMessage(
      "Заказ на закупку",
    ),
    "moduleGivenOrderLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал заказов на закупку",
    ),
    "moduleHumanResources": MessageLookupByLibrary.simpleMessage(
      "Управление персоналом",
    ),
    "moduleImportFilesDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Файлы импорта",
    ),
    "moduleIncomingBankTransfer": MessageLookupByLibrary.simpleMessage(
      "Входящий банковский перевод",
    ),
    "moduleInterWarehouseOrderDocument": MessageLookupByLibrary.simpleMessage(
      "Заказ на перемещение",
    ),
    "moduleInterWarehouseShippingDocument":
        MessageLookupByLibrary.simpleMessage("Транспортная накладная"),
    "moduleInterWarehouseTransferDocument":
        MessageLookupByLibrary.simpleMessage(
          "Накладная межскладского перемещения",
        ),
    "moduleLedgers": MessageLookupByLibrary.simpleMessage("Журналы"),
    "moduleMainGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Основные группы товаров",
    ),
    "moduleManufacturerDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Производители",
    ),
    "moduleMovementGroupCard": MessageLookupByLibrary.simpleMessage(
      "Группы движений",
    ),
    "moduleOrganizationParameters": MessageLookupByLibrary.simpleMessage(
      "Параметры организации",
    ),
    "moduleOutgoingBankTransfer": MessageLookupByLibrary.simpleMessage(
      "Исходящий банковский перевод",
    ),
    "modulePriceChangeVoucher": MessageLookupByLibrary.simpleMessage(
      "Ордер изменения цен",
    ),
    "modulePriceDefinitionCard": MessageLookupByLibrary.simpleMessage("Цены"),
    "modulePriceListDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Прайс-листы",
    ),
    "modulePrintSettings": MessageLookupByLibrary.simpleMessage(
      "Настройки печати",
    ),
    "modulePrivilegeDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Привилегии",
    ),
    "moduleProductDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Товары",
    ),
    "moduleProductTransferSlip": MessageLookupByLibrary.simpleMessage(
      "Ордер перемещения",
    ),
    "moduleProduction": MessageLookupByLibrary.simpleMessage("Производство"),
    "moduleProjectDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Проекты",
    ),
    "moduleProjectTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал проектных операций",
    ),
    "modulePurchaseConditionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал условий закупки",
    ),
    "modulePurchaseInvoice": MessageLookupByLibrary.simpleMessage(
      "Счёт-фактура закупки",
    ),
    "modulePurchaseOffer": MessageLookupByLibrary.simpleMessage(
      "Коммерческое предложение на закупку",
    ),
    "modulePurchaseOfferLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал предложений закупки",
    ),
    "modulePurchaseRequest": MessageLookupByLibrary.simpleMessage(
      "Заявка на закупку",
    ),
    "modulePurchaseRequestLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал заявок на закупку",
    ),
    "modulePurchaseReturnInvoice": MessageLookupByLibrary.simpleMessage(
      "Счёт-фактура возврата закупки",
    ),
    "modulePurchaseReturnRequest": MessageLookupByLibrary.simpleMessage(
      "Запрос на возврат закупки",
    ),
    "modulePurchaseReturnWaybill": MessageLookupByLibrary.simpleMessage(
      "Накладная возврата закупки",
    ),
    "modulePurchaseWaybill": MessageLookupByLibrary.simpleMessage(
      "Приходная накладная закупки",
    ),
    "modulePurchasingManagement": MessageLookupByLibrary.simpleMessage(
      "Управление закупками",
    ),
    "moduleReceivedOrder": MessageLookupByLibrary.simpleMessage(
      "Заказ на продажу",
    ),
    "moduleReceivedOrderLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал заказов на продажу",
    ),
    "moduleReportSetting": MessageLookupByLibrary.simpleMessage(
      "Настройки отчётов",
    ),
    "moduleReports": MessageLookupByLibrary.simpleMessage("Отчёты"),
    "moduleResponsibilityCenterDefinitionCard":
        MessageLookupByLibrary.simpleMessage("Центры ответственности"),
    "moduleResponsibilityCenterTransactionLedger":
        MessageLookupByLibrary.simpleMessage(
          "Журнал операций центра ответственности",
        ),
    "moduleRetailSales": MessageLookupByLibrary.simpleMessage(
      "Розничные продажи",
    ),
    "moduleRoleDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Роли пользователей",
    ),
    "moduleSaleInvoice": MessageLookupByLibrary.simpleMessage(
      "Счёт-фактура продажи",
    ),
    "moduleSaleOffer": MessageLookupByLibrary.simpleMessage(
      "Коммерческое предложение",
    ),
    "moduleSaleOfferLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал предложений продажи",
    ),
    "moduleSaleReturnInvoice": MessageLookupByLibrary.simpleMessage(
      "Счёт возврата",
    ),
    "moduleSaleReturnWaybill": MessageLookupByLibrary.simpleMessage(
      "Накладная возврата",
    ),
    "moduleSaleWaybill": MessageLookupByLibrary.simpleMessage(
      "Расходная накладная",
    ),
    "moduleSalesManagement": MessageLookupByLibrary.simpleMessage(
      "Управление продажами",
    ),
    "moduleSalesReturnRequest": MessageLookupByLibrary.simpleMessage(
      "Запрос на возврат",
    ),
    "moduleSerialNumberDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Карточка серийного номера",
    ),
    "moduleSerialNumberMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал движения серийных номеров",
    ),
    "moduleService": MessageLookupByLibrary.simpleMessage("Услуги"),
    "moduleServiceDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Услуги",
    ),
    "moduleServiceExpenseManagement": MessageLookupByLibrary.simpleMessage(
      "Управление услугами и расходами",
    ),
    "moduleServiceMainGroupCard": MessageLookupByLibrary.simpleMessage(
      "Основные группы услуг",
    ),
    "moduleServicePurchaseContract": MessageLookupByLibrary.simpleMessage(
      "Договор закупки услуг",
    ),
    "moduleServiceRecipe": MessageLookupByLibrary.simpleMessage(
      "Рецепт услуги",
    ),
    "moduleServiceSalesContract": MessageLookupByLibrary.simpleMessage(
      "Договор продажи услуг",
    ),
    "moduleServiceSubGroupCard": MessageLookupByLibrary.simpleMessage(
      "Подгруппы услуг",
    ),
    "moduleServiceTransactionLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал операций услуг",
    ),
    "moduleSettings": MessageLookupByLibrary.simpleMessage("Настройки"),
    "moduleShelfDefinitionCard": MessageLookupByLibrary.simpleMessage("Полки"),
    "moduleSizeDefinitionCard": MessageLookupByLibrary.simpleMessage("Размеры"),
    "moduleSizeGroupCard": MessageLookupByLibrary.simpleMessage(
      "Группы размеров",
    ),
    "moduleSizeGroupDetailCard": MessageLookupByLibrary.simpleMessage(
      "Детали группы размеров",
    ),
    "moduleSizeMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал движения размеров",
    ),
    "moduleStockCountResultsLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал результатов инвентаризации",
    ),
    "moduleStockManagement": MessageLookupByLibrary.simpleMessage(
      "Управление складом",
    ),
    "moduleStockMovementLedger": MessageLookupByLibrary.simpleMessage(
      "Журнал складских движений",
    ),
    "moduleStoreBranchDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Филиалы",
    ),
    "moduleSubGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Подгруппы товаров",
    ),
    "moduleSystemSettings": MessageLookupByLibrary.simpleMessage(
      "Системные настройки",
    ),
    "moduleTaxDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Карточка налога",
    ),
    "moduleTransferEntryWarehouseDocument":
        MessageLookupByLibrary.simpleMessage("Начальный приход"),
    "moduleTransferExitWarehouseDocument": MessageLookupByLibrary.simpleMessage(
      "Начальный расход",
    ),
    "moduleUnitDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Единицы измерения",
    ),
    "moduleUserDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Пользователи",
    ),
    "moduleUserGroupDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Группы пользователей",
    ),
    "moduleWarehouseDefinitionCard": MessageLookupByLibrary.simpleMessage(
      "Склады",
    ),
    "moduleWorkflow": MessageLookupByLibrary.simpleMessage("Рабочий процесс"),
    "modules": MessageLookupByLibrary.simpleMessage("Модули"),
    "mustBeAtLeastMinlengthCharacters": m1,
    "mustBeAtMostMaxlengthCharacters": m2,
    "next": MessageLookupByLibrary.simpleMessage("Далее"),
    "organizationColor": MessageLookupByLibrary.simpleMessage("Цветовая схема"),
    "parameters": MessageLookupByLibrary.simpleMessage("Параметры"),
    "password": MessageLookupByLibrary.simpleMessage("Пароль"),
    "passwordRecovery": MessageLookupByLibrary.simpleMessage(
      "Восстановление пароля",
    ),
    "passwordRequirementLettersNumbers": MessageLookupByLibrary.simpleMessage(
      "Пароль должен содержать буквы и цифры",
    ),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Пароли не совпадают",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Политикой конфиденциальности",
    ),
    "rememberMe": MessageLookupByLibrary.simpleMessage("Запомнить"),
    "repeatPassword": MessageLookupByLibrary.simpleMessage("Повторите пароль"),
    "reset": MessageLookupByLibrary.simpleMessage("Сброс"),
    "resetPassword": MessageLookupByLibrary.simpleMessage("Сбросить пароль"),
    "signUp": MessageLookupByLibrary.simpleMessage("Регистрация"),
    "system": MessageLookupByLibrary.simpleMessage("Системная"),
    "termsAndConditions": MessageLookupByLibrary.simpleMessage(
      "Условиями и положениями",
    ),
    "termsPolicy": MessageLookupByLibrary.simpleMessage(
      "Продолжая, вы соглашаетесь с Условиями и положениями и Политикой конфиденциальности.",
    ),
    "textSize": MessageLookupByLibrary.simpleMessage("Размер текста"),
    "verifyCodeWasSentToEmail": m3,
    "yourName": MessageLookupByLibrary.simpleMessage("Ваше имя"),
    "yourPassword": MessageLookupByLibrary.simpleMessage("Ваш пароль"),
  };
}
