import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';
import 'package:vaps_erp/features/taxes/domain/tax.dart';

class SaleInvoiceListItemVm {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final NameRefDto account;
  final NameRefDto? branch;

  const SaleInvoiceListItemVm({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.account,
    this.branch,
  });
}

class SaleInvoiceHeaderDetailsVm {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final List<SaleInvoiceLineDetailsVm> lines;

  const SaleInvoiceHeaderDetailsVm({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.lines,
  });
}

class SaleInvoiceLineDetailsVm {
  final String id;
  final int lineNumber;
  final DocumentItemType itemType;
  final ProductShort item;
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
  final TaxBo vatType;
  final num vatAmount;
  final TaxBo exciseTaxType;
  final num exciseTaxAmount;
  final num roadTaxAmount;
  final TaxBo omvTaxType;
  final num omvTaxAmount;
  final String? responsiblePersonId;
  final String? approvedUserId;
  final String? closingReasonId;
  final bool isConfirmed;
  final bool isClosed;
  final String? deliveryTypeId;
  final String? description;

  const SaleInvoiceLineDetailsVm({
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
}
