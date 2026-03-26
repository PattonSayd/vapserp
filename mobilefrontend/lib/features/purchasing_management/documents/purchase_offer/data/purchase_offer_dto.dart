import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/domain/purchase_offer_vm.dart';
import 'package:vaps_erp/features/taxes/data/tax_dto.dart';

class PurchaseOfferListItemDto
    extends EntityConverter<PurchaseOfferListItemVm> {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final NameRefDto account;

  const PurchaseOfferListItemDto({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.account,
  });

  factory PurchaseOfferListItemDto.fromJson(Map<String, dynamic> json) {
    return PurchaseOfferListItemDto(
      id: json['id'] as String,
      documentDate: json['documentDate'] as String,
      documentSerial: json['documentSerial'] as String,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      account: NameRefDto.fromJson(json['account'] as Map<String, dynamic>),
    );
  }

  @override
  PurchaseOfferListItemVm get toEntity {
    return PurchaseOfferListItemVm(
      id: id,
      documentDate: documentDate,
      documentSerial: documentSerial,
      externalDocumentNumber: externalDocumentNumber,
      externalDocumentDate: externalDocumentDate,
      account: account,
    );
  }
}

class PurchaseOfferHeaderDetailsDto
    extends EntityConverter<PurchaseOfferHeaderDetailsVm> {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final NameRefDto account;
  final List<PurchaseOfferLineDetailsDto> lines;

  const PurchaseOfferHeaderDetailsDto({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.account,
    required this.lines,
  });

  @override
  PurchaseOfferHeaderDetailsVm get toEntity {
    return PurchaseOfferHeaderDetailsVm(
      id: id,
      documentDate: documentDate,
      documentSerial: documentSerial,
      externalDocumentNumber: externalDocumentNumber,
      externalDocumentDate: externalDocumentDate,
      account: account,
      lines: lines.map((e) => e.toEntity).toList(),
    );
  }

  factory PurchaseOfferHeaderDetailsDto.fromJson(Map<String, dynamic> json) {
    return PurchaseOfferHeaderDetailsDto(
      id: json['id'] as String,
      documentDate: json['documentDate'] as String,
      documentSerial: json['documentSerial'] as String,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      account: NameRefDto.fromJson(json['account'] as Map<String, dynamic>),
      lines: (json['entityLines'] as List<dynamic>)
          .map(
            (e) =>
                PurchaseOfferLineDetailsDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}

class PurchaseOfferLineDetailsDto
    extends EntityConverter<PurchaseOfferLineDetailsVm> {
  final String id;
  final int lineNumber;
  final int itemType;
  final ProductShortDto item;
  final num quantity;
  final NameRefDto unit;
  final num unitPrice;
  final num subTotal;
  final num discount;
  final num netAmount;
  final NameRefDto? batch;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;
  final List<CountByItem> colors;
  final List<CountByItem> sizes;
  final String deliveryDate;
  final num? deliveryType;
  final TaxDto vatType;
  final num vatAmount;
  final TaxDto exciseTaxType;
  final num exciseTaxAmount;
  final num roadTaxAmount;
  final TaxDto omvTaxType;
  final num omvTaxAmount;
  final String? responsiblePersonId;
  final String? approvedUserId;
  final String? closingReasonId;
  final bool isConfirmed;
  final bool isClosed;
  final String? deliveryTypeId;
  final String? description;
  final NameRefDto? exportImport;

  const PurchaseOfferLineDetailsDto({
    required this.id,
    required this.lineNumber,
    required this.itemType,
    required this.item,
    required this.quantity,
    required this.unit,
    required this.unitPrice,
    required this.subTotal,
    required this.discount,
    required this.netAmount,
    this.batch,
    this.responsibilityCenter,
    this.project,
    required this.colors,
    required this.sizes,
    required this.deliveryDate,
    this.deliveryType,
    required this.vatType,
    required this.vatAmount,
    required this.exciseTaxType,
    required this.exciseTaxAmount,
    required this.roadTaxAmount,
    required this.omvTaxType,
    required this.omvTaxAmount,
    this.responsiblePersonId,
    this.approvedUserId,
    this.closingReasonId,
    required this.isConfirmed,
    required this.isClosed,
    this.deliveryTypeId,
    this.description,
    this.exportImport,
  });

  @override
  PurchaseOfferLineDetailsVm get toEntity {
    return PurchaseOfferLineDetailsVm(
      id: id,
      lineNumber: lineNumber,
      itemType: DocumentItemType.fromValue(itemType),
      item: item.toEntity,
      quantity: quantity,
      unit: unit,
      unitPrice: unitPrice,
      subTotal: subTotal,
      discount: discount,
      netAmount: netAmount,
      batch: batch,
      responsibilityCenter: responsibilityCenter,
      project: project,
      colors: colors,
      sizes: sizes,
      deliveryDate: deliveryDate,
      deliveryType: deliveryType,
      vatType: vatType.toEntity,
      vatAmount: vatAmount,
      exciseTaxType: exciseTaxType.toEntity,
      exciseTaxAmount: exciseTaxAmount,
      roadTaxAmount: roadTaxAmount,
      omvTaxType: omvTaxType.toEntity,
      omvTaxAmount: omvTaxAmount,
      responsiblePersonId: responsiblePersonId,
      approvedUserId: approvedUserId,
      closingReasonId: closingReasonId,
      isConfirmed: isConfirmed,
      isClosed: isClosed,
      deliveryTypeId: deliveryTypeId,
      description: description,
      exportImport: exportImport,
    );
  }

  factory PurchaseOfferLineDetailsDto.fromJson(Map<String, dynamic> json) {
    return PurchaseOfferLineDetailsDto(
      id: json['id'] as String,
      lineNumber: json['lineNumber'] as int,
      itemType: json['itemType'] as int,
      item: ProductShortDto.fromJson(json['item'] as Map<String, dynamic>),
      quantity: json['quantity'] as num,
      unit: NameRefDto.fromJson(json['unit'] as Map<String, dynamic>),
      unitPrice: json['unitPrice'] as num,
      subTotal: json['subTotal'] as num,
      discount: json['discount'] as num,
      netAmount: json['netAmount'] as num,
      batch: json['batch'] != null
          ? NameRefDto.fromJson(json['batch'] as Map<String, dynamic>)
          : null,
      responsibilityCenter: json['responsibilityCenter'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenter'] as Map<String, dynamic>,
            )
          : null,
      project: json['project'] != null
          ? NameRefDto.fromJson(json['project'] as Map<String, dynamic>)
          : null,
      colors: (json['colors'] as List<dynamic>)
          .map((e) => CountByItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      sizes: (json['sizes'] as List<dynamic>)
          .map((e) => CountByItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      deliveryDate: json['deliveryDate'] as String,
      deliveryType: json['deliveryType'] as num?,
      vatType: TaxDto.fromJson(json['vatType'] as Map<String, dynamic>),
      vatAmount: json['vatAmount'] as num,
      exciseTaxType: TaxDto.fromJson(
        json['exciseTaxType'] as Map<String, dynamic>,
      ),
      exciseTaxAmount: json['exciseTaxAmount'] as num,
      roadTaxAmount: json['roadTaxAmount'] as num,
      omvTaxType: TaxDto.fromJson(json['omvTaxType'] as Map<String, dynamic>),
      omvTaxAmount: json['omvTaxAmount'] as num,
      responsiblePersonId: json['responsiblePersonId'] as String?,
      approvedUserId: json['approvedUserId'] as String?,
      closingReasonId: json['closingReasonId'] as String?,
      isConfirmed: json['isConfirmed'] as bool,
      isClosed: json['isClosed'] as bool,
      deliveryTypeId: json['deliveryTypeId'] as String?,
      description: json['description'] as String?,
      exportImport: json['exportImport'] != null
          ? NameRefDto.fromJson(json['exportImport'] as Map<String, dynamic>)
          : null,
    );
  }
}
