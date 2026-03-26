import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/models/count_by_item.dart';
import 'package:vaps_erp/features/documents/models/document_item_type.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/domain/purchase_request_vm.dart';

class PurchaseRequestListItemDto
    extends EntityConverter<PurchaseRequestListItemVm> {
  final String id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;

  const PurchaseRequestListItemDto({
    required this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
  });

  factory PurchaseRequestListItemDto.fromJson(Map<String, dynamic> json) {
    return PurchaseRequestListItemDto(
      id: json['id'] as String,
      documentDate: json['documentDate'] as String,
      documentSerial: json['documentSerial'] as String,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      externalDocumentDate: json['externalDocumentDate'] as String?,
    );
  }

  @override
  PurchaseRequestListItemVm get toEntity {
    return PurchaseRequestListItemVm(
      id: id,
      documentDate: documentDate,
      documentSerial: documentSerial,
      externalDocumentNumber: externalDocumentNumber,
      externalDocumentDate: externalDocumentDate,
    );
  }
}

class PurchaseRequestHeaderDetailsDto
    extends EntityConverter<PurchaseRequestHeaderDetailsVm> {
  final String? id;
  final String documentDate;
  final String documentSerial;
  final String? externalDocumentNumber;
  final String? externalDocumentDate;
  final List<PurchaseRequestLineDetailsDto> lines;

  const PurchaseRequestHeaderDetailsDto({
    this.id,
    required this.documentDate,
    required this.documentSerial,
    this.externalDocumentNumber,
    this.externalDocumentDate,
    required this.lines,
  });

  @override
  PurchaseRequestHeaderDetailsVm get toEntity {
    return PurchaseRequestHeaderDetailsVm(
      id: id,
      documentDate: documentDate,
      documentSerial: documentSerial,
      externalDocumentNumber: externalDocumentNumber,
      externalDocumentDate: externalDocumentDate,
      lines: lines.map((e) => e.toEntity).toList(),
    );
  }

  factory PurchaseRequestHeaderDetailsDto.fromJson(Map<String, dynamic> json) {
    return PurchaseRequestHeaderDetailsDto(
      id: json['id'] as String?,
      documentDate: json['documentDate'] as String,
      documentSerial: json['documentSerial'] as String,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      lines: (json['lines'] as List<dynamic>)
          .map(
            (e) => PurchaseRequestLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }
}

class PurchaseRequestLineDetailsDto
    extends EntityConverter<PurchaseRequestLineDetailsVm> {
  final String id;
  final int lineNumber;
  final int itemType;
  final ProductShortDto item;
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

  const PurchaseRequestLineDetailsDto({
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
    this.warehouse,
    this.requestedBy,
  });

  @override
  PurchaseRequestLineDetailsVm get toEntity {
    return PurchaseRequestLineDetailsVm(
      id: id,
      lineNumber: lineNumber,
      itemType: DocumentItemType.fromValue(itemType),
      item: item.toEntity,
      quantity: quantity,
      unit: unit,
      batch: batch,
      responsibilityCenter: responsibilityCenter,
      project: project,
      colors: colors,
      sizes: sizes,
      deliveryDate: deliveryDate,
      deliveryType: deliveryType,
      approvedUserId: approvedUserId,
      closingReasonId: closingReasonId,
      isConfirmed: isConfirmed,
      isClosed: isClosed,
      description: description,
      deliveredQuantity: deliveredQuantity,
      warehouse: warehouse,
      requestedBy: requestedBy,
    );
  }

  factory PurchaseRequestLineDetailsDto.fromJson(Map<String, dynamic> json) {
    return PurchaseRequestLineDetailsDto(
      id: json['id'] as String,
      lineNumber: json['lineNumber'] as int,
      itemType: json['itemType'] as int,
      item: ProductShortDto.fromJson(json['item'] as Map<String, dynamic>),
      quantity: json['quantity'] as num,
      unit: NameRefDto.fromJson(json['unitId'] as Map<String, dynamic>),
      deliveredQuantity: json['deliveredQuantity'] as num,
      warehouse: json['warehouseId'] != null
          ? NameRefDto.fromJson(json['warehouseId'] as Map<String, dynamic>)
          : null,
      responsibilityCenter: json['responsibilityCenterId'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenterId'] as Map<String, dynamic>,
            )
          : null,
      project: json['projectId'] != null
          ? NameRefDto.fromJson(json['projectId'] as Map<String, dynamic>)
          : null,
      batch: json['batchId'] != null
          ? NameRefDto.fromJson(json['batchId'] as Map<String, dynamic>)
          : null,
      requestedBy: json['requestedById'] != null
          ? NameRefDto.fromJson(
              json['requestedById'] as Map<String, dynamic>,
            )
          : null,
      approvedUserId: json['approvedUserId'] != null
          ? NameRefDto.fromJson(
              json['approvedUserId'] as Map<String, dynamic>,
            )
          : null,
      closingReasonId: json['closingReasonId'] != null
          ? NameRefDto.fromJson(
              json['closingReasonId'] as Map<String, dynamic>,
            )
          : null,
      isConfirmed: json['isConfirmed'] as bool,
      isClosed: json['isClosed'] as bool,
      deliveryDate: json['deliveryDate'] as String?,
      deliveryType: json['deliveryTypeId'] != null
          ? NameRefDto.fromJson(
              json['deliveryTypeId'] as Map<String, dynamic>,
            )
          : null,
      description: json['description'] as String?,
      colors: (json['colors'] as List<dynamic>)
          .map((e) => CountByItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      sizes: (json['sizes'] as List<dynamic>)
          .map((e) => CountByItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
