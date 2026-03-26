import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/domain/sele_invoice_vm.dart';
import 'package:vaps_erp/features/taxes/data/tax_dto.dart';

class SaleInvoiceListItemDto extends EntityConverter<SaleInvoiceListItemVm> {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final NameRefDto account;

  const SaleInvoiceListItemDto({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.account,
  });

  factory SaleInvoiceListItemDto.fromJson(Map<String, dynamic> json) {
    return SaleInvoiceListItemDto(
      id: json['id'] as String,
      documentDate: json['documentDate'] as String,
      documentSerial: json['documentSerial'] as String,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      account: NameRefDto.fromJson(json['accountId'] as Map<String, dynamic>),
    );
  }

  @override
  SaleInvoiceListItemVm get toEntity {
    return SaleInvoiceListItemVm(
      id: id,
      documentDate: documentDate,
      documentSerial: documentSerial,
      externalDocumentNumber: externalDocumentNumber,
      externalDocumentDate: externalDocumentDate,
      account: account,
    );
  }
}

class SaleInvoiceHeaderDetailsDto
    extends EntityConverter<SaleInvoiceHeaderDetailsVm> {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final List<SaleInvoiceLineDetailsDto> lines;

  const SaleInvoiceHeaderDetailsDto({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.lines,
  });

  @override
  SaleInvoiceHeaderDetailsVm get toEntity {
    return SaleInvoiceHeaderDetailsVm(
      id: id,
      documentDate: documentDate,
      documentSerial: documentSerial,
      externalDocumentNumber: externalDocumentNumber,
      externalDocumentDate: externalDocumentDate,
      lines: lines.map((e) => e.toEntity).toList(),
    );
  }

  factory SaleInvoiceHeaderDetailsDto.fromJson(Map<String, dynamic> json) {
    return SaleInvoiceHeaderDetailsDto(
      id: json['id'] as String,
      documentDate: json['documentDate'] as String,
      documentSerial: json['documentSerial'] as String,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      lines: (json['lines'] as List<dynamic>)
          .map(
            (e) =>
                SaleInvoiceLineDetailsDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}

class SaleInvoiceLineDetailsDto
    extends EntityConverter<SaleInvoiceLineDetailsVm> {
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

  const SaleInvoiceLineDetailsDto({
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
  });

  @override
  SaleInvoiceLineDetailsVm get toEntity {
    return SaleInvoiceLineDetailsVm(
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
    );
  }

  factory SaleInvoiceLineDetailsDto.fromJson(Map<String, dynamic> json) {
    return SaleInvoiceLineDetailsDto(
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
    );
  }
}
