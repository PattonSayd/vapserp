import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_base_view_model.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class SaleWaybillVm extends DocumentBaseViewModel {
  final bool isReturn;
  final NameRef account;
  final NameRef? branch;

  const SaleWaybillVm({
    required super.id,
    required super.documentSerial,
    required super.documentNumber,
    required super.documentDate,
    required super.documentType,
    required super.totalAmount,
    required super.totalQuantity,
    required super.auditable,
    super.externalDocumentNumber,
    super.externalDocumentDate,
    required this.isReturn,
    required this.account,
    this.branch,
  });
}

class SaleWaybillHeaderDetailsVm {
  final String id;
  final String? movementGroup1;
  final String? movementGroup2;
  final String? movementGroup3;
  final int documentType;
  final bool isReturn;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int accountType;
  final NameRefDto account;
  final NameRefDto? branch;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto? fromWarehouse;
  final List<SaleWaybillLineDetailsVm> details;
  final Auditable auditable;

  bool get allSameWarehouse => fromWarehouse != null;

  const SaleWaybillHeaderDetailsVm({
    required this.id,
    this.movementGroup1,
    this.movementGroup2,
    this.movementGroup3,
    required this.documentType,
    required this.isReturn,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.accountType,
    required this.account,
    this.branch,
    required this.totalAmount,
    required this.totalQuantity,
    this.fromWarehouse,
    required this.details,
    required this.auditable,
  });
}

class SaleWaybillLineDetailsVm {
  final String? id;
  final int lineNumber;
  final ProductShort product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num subTotal;
  final num netAmount;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;
  final NameRefDto? fromWarehouse;
  final num discount;
  final NameRefDto vatType;
  final num vat;
  final NameRefDto exciseTaxType;
  final NameRefDto omvTaxType;
  final num? costPrice;
  final num netWeight;
  final NameRefDto priceType;
  final NameRefDto? salesPerson;
  final String? description;
  final String? batchId;
  final List<CountByItem> serialNumbers;
  final List<CountByItem> sizes;
  final List<CountByItem> colors;
  final Currency currency;

  const SaleWaybillLineDetailsVm({
    this.id,
    required this.lineNumber,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    required this.unitPrice,
    required this.subTotal,
    required this.netAmount,
    this.responsibilityCenter,
    this.project,
    this.fromWarehouse,
    required this.discount,
    required this.vatType,
    required this.vat,
    required this.exciseTaxType,
    required this.omvTaxType,
    this.costPrice,
    required this.netWeight,
    required this.priceType,
    this.salesPerson,
    this.description,
    this.batchId,
    required this.serialNumbers,
    required this.sizes,
    required this.colors,
    required this.currency,
  });
}
