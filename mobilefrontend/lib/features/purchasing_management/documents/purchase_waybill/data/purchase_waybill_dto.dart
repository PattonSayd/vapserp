import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/currencies/data/dtos/currency_dto.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/domain/purchase_waybill_vm.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';

class PurchaseWaybillListItemDto
    extends EntityConverter<PurchaseWaybillListItemVm> {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int documentType;
  final num totalAmount;
  final num totalQuantity;
  final bool isReturn;
  final NameRefDto account;
  final NameRefDto? branch;
  final Auditable auditable;

  const PurchaseWaybillListItemDto({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.documentType,
    required this.totalAmount,
    required this.totalQuantity,
    required this.isReturn,
    required this.account,
    this.branch,
    required this.auditable,
  });

  factory PurchaseWaybillListItemDto.fromJson(Map<String, dynamic> json) {
    return PurchaseWaybillListItemDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      documentType: json['documentType'] as int,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      isReturn: json['isReturn'] as bool,
      account: NameRefDto.fromJson(json['account'] as Map<String, dynamic>),
      branch: json['branch'] != null
          ? NameRefDto.fromJson(json['branch'] as Map<String, dynamic>)
          : null,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  PurchaseWaybillListItemVm get toEntity {
    return PurchaseWaybillListItemVm(
      id: id,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      documentType: documentType,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      isReturn: isReturn,
      account: account.toEntity,
      branch: branch?.toEntity,
      auditable: auditable,
    );
  }
}

class PurchaseWaybillHeaderDetailsDto
    extends EntityConverter<PurchaseWaybillHeaderDetailsVm> {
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
  final NameRefDto fromWarehouse;
  final List<PurchaseWaybillLineDetailsDto> details;
  final Auditable auditable;

  const PurchaseWaybillHeaderDetailsDto({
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
    required this.fromWarehouse,
    required this.details,
    required this.auditable,
  });

  factory PurchaseWaybillHeaderDetailsDto.fromJson(Map<String, dynamic> json) {
    return PurchaseWaybillHeaderDetailsDto(
      id: json['id'] as String,
      movementGroup1: json['movementGroup1'] as String?,
      movementGroup2: json['movementGroup2'] as String?,
      movementGroup3: json['movementGroup3'] as String?,
      documentType: json['documentType'] as int,
      isReturn: json['isReturn'] as bool,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      accountType: json['accountType'] as int,
      account: NameRefDto.fromJson(json['account'] as Map<String, dynamic>),
      branch: json['branch'] != null
          ? NameRefDto.fromJson(json['branch'] as Map<String, dynamic>)
          : null,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      fromWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      details: (json['details'] as List<dynamic>)
          .map(
            (e) => PurchaseWaybillLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  PurchaseWaybillHeaderDetailsVm get toEntity {
    return PurchaseWaybillHeaderDetailsVm(
      id: id,
      movementGroup1: movementGroup1,
      movementGroup2: movementGroup2,
      movementGroup3: movementGroup3,
      documentType: documentType,
      isReturn: isReturn,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      accountType: accountType,
      account: account,
      branch: branch,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      toWarehouse: _allSameWarehouse(details) ? fromWarehouse : null,
      details: details.map((e) => e.toEntity).toList(),
      auditable: auditable,
    );
  }

  bool _allSameWarehouse(List<PurchaseWaybillLineDetailsDto> details) {
    final firstId = details.first.toWarehouse.id;
    return details.every((d) => d.toWarehouse.id == firstId);
  }
}

class PurchaseWaybillLineDetailsDto
    extends EntityConverter<PurchaseWaybillLineDetailsVm> {
  // из Api null временно
  final String? id;
  final int lineNumber;
  final ProductShortDto product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num subTotal;
  final num netAmount;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;
  final NameRefDto toWarehouse;
  final num discountAmount;
  final num promotionAmount;
  final num giftAmount;
  final NameRefDto vatType;
  final num vatAmount;
  final NameRefDto exciseTaxType;
  final num exciseTaxAmount;
  final num roadTaxAmount;
  final NameRefDto omvTaxType;
  final num omvTaxAmount;
  final num? costPrice;
  final num netWeight;
  final NameRefDto priceType;
  final NameRefDto? salesPerson;
  final String? description;
  final String? batchId;
  final List<CountByItem> serialNumbers;
  final List<CountByItem> sizes;
  final List<CountByItem> colors;
  final CurrencyDto currency;

  const PurchaseWaybillLineDetailsDto({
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
    required this.toWarehouse,
    required this.discountAmount,
    required this.promotionAmount,
    required this.giftAmount,
    required this.vatType,
    required this.vatAmount,
    required this.exciseTaxType,
    required this.exciseTaxAmount,
    required this.roadTaxAmount,
    required this.omvTaxType,
    required this.omvTaxAmount,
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

  @override
  PurchaseWaybillLineDetailsVm get toEntity {
    return PurchaseWaybillLineDetailsVm(
      id: id,
      lineNumber: lineNumber,
      product: product.toEntity,
      quantity: quantity,
      stockUnit: stockUnit,
      unitPrice: unitPrice,
      subTotal: subTotal,
      netAmount: netAmount,
      responsibilityCenter: responsibilityCenter,
      project: project,
      toWarehouse: toWarehouse,
      discount: discountAmount + promotionAmount + giftAmount,
      vatType: vatType,
      vat: vatAmount + exciseTaxAmount + roadTaxAmount + omvTaxAmount,
      exciseTaxType: exciseTaxType,
      omvTaxType: omvTaxType,
      costPrice: costPrice,
      netWeight: netWeight,
      priceType: priceType,
      salesPerson: salesPerson,
      description: description,
      batchId: batchId,
      serialNumbers: serialNumbers,
      sizes: sizes,
      colors: colors,
      currency: currency.toEntity,
    );
  }

  factory PurchaseWaybillLineDetailsDto.fromJson(Map<String, dynamic> json) {
    return PurchaseWaybillLineDetailsDto(
      id: json['id'] as String?,
      lineNumber: json['lineNumber'] as int,
      product: ProductShortDto.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      quantity: json['quantity'] as num,
      stockUnit: NameRefDto.fromJson(json['stockUnit'] as Map<String, dynamic>),
      unitPrice: json['unitPrice'] as num,
      subTotal: json['subTotal'] as num,
      netAmount: json['netAmount'] as num,
      responsibilityCenter: json['responsibilityCenter'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenter'] as Map<String, dynamic>,
            )
          : null,
      project: json['project'] != null
          ? NameRefDto.fromJson(json['project'] as Map<String, dynamic>)
          : null,
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      discountAmount: json['discountAmount'] as num,
      promotionAmount: json['promotionAmount'] as num,
      giftAmount: json['giftAmount'] as num,
      vatType: NameRefDto.fromJson(json['vatType'] as Map<String, dynamic>),
      vatAmount: json['vatAmount'] as num,
      exciseTaxType: NameRefDto.fromJson(
        json['exciseTaxType'] as Map<String, dynamic>,
      ),
      exciseTaxAmount: json['exciseTaxAmount'] as num,
      roadTaxAmount: json['roadTaxAmount'] as num,
      omvTaxType: NameRefDto.fromJson(
        json['omvTaxType'] as Map<String, dynamic>,
      ),
      omvTaxAmount: json['omvTaxAmount'] as num,
      costPrice: json['costPrice'] as num?,
      netWeight: json['netWeight'] as num,
      priceType: NameRefDto.fromJson(json['priceType'] as Map<String, dynamic>),
      salesPerson: json['salesPerson'] != null
          ? NameRefDto.fromJson(json['salesPerson'] as Map<String, dynamic>)
          : null,
      description: json['description'] as String?,
      batchId: json['batchId'] as String?,
      serialNumbers: (json['serialNumberList'] as List<dynamic>)
          .map((e) => CountByItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      sizes: (json['sizeList'] as List<dynamic>)
          .map((e) => CountByItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      colors:
          (json['colorLis'] as List<dynamic>? ??
                  json['colorList'] as List<dynamic>)
              .map((e) => CountByItem.fromJson(e as Map<String, dynamic>))
              .toList(),
      currency: CurrencyDto.fromJson(json['currency'] as Map<String, dynamic>),
    );
  }
}
