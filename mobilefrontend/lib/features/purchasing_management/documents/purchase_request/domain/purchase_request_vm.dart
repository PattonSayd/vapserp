import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class PurchaseRequestListItemVm {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;

  const PurchaseRequestListItemVm({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
  });
}

class PurchaseRequestHeaderDetailsVm {
  final String? id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final List<PurchaseRequestLineDetailsVm> lines;

  const PurchaseRequestHeaderDetailsVm({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.lines,
  });
}

class PurchaseRequestLineDetailsVm {
  final String id;
  final int lineNumber;
  final DocumentItemType itemType;
  final ProductShort item;
  final NameRefDto unit;
  final num quantity;
  final num deliveredQuantity;
  final NameRefDto? warehouse;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;
  final NameRefDto? batch;
  final NameRefDto? requestedBy;
  final NameRefDto? approvedUserId;
  final NameRefDto? closingReasonId;
  final bool isConfirmed;
  final bool isClosed;
  final String? deliveryDate;
  final NameRefDto? deliveryType;
  final String? description;
  final List<CountByItem> colors;
  final List<CountByItem> sizes;

  const PurchaseRequestLineDetailsVm({
    required this.id,
    required this.lineNumber,
    required this.itemType,
    required this.item,
    required this.quantity,
    required this.unit,
    this.batch,
    this.responsibilityCenter,
    this.project,
    required this.colors,
    required this.sizes,
    required this.deliveryDate,
    this.deliveryType,
    this.approvedUserId,
    this.closingReasonId,
    required this.isConfirmed,
    required this.isClosed,
    this.description,
    required this.deliveredQuantity,

    this.requestedBy,
    this.warehouse,
  });
}
