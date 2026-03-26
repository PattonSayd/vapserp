import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/domain/inter_warehouse_transfer_vm.dart';

class InterWarehouseTransferListItemDto
    extends EntityConverter<InterWarehouseTransferListItemVm> {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int documentType;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto fromWarehouse;
  final NameRefDto toWarehouse;
  final Auditable auditable;

  const InterWarehouseTransferListItemDto({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.documentType,
    required this.totalAmount,
    required this.totalQuantity,
    required this.fromWarehouse,
    required this.toWarehouse,
    required this.auditable,
  });

  factory InterWarehouseTransferListItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseTransferListItemDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      documentType: json['documentType'] as int,
      fromWarehouse: NameRefDto.fromJson(
        json['fromWarehouse'] as Map<String, dynamic>,
      ),
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  InterWarehouseTransferListItemVm get toEntity {
    return InterWarehouseTransferListItemVm(
      id: id,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      fromWarehouse: fromWarehouse,
      toWarehouse: toWarehouse,
      documentType: documentType,
      auditable: auditable,
    );
  }
}

class InterWarehouseTransferHeaderDetailsDto
    extends EntityConverter<InterWarehouseTransferHeaderDetailsVm> {
  final String id;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final int documentType;
  final num totalAmount;
  final num totalQuantity;
  final NameRefDto fromWarehouse;
  final NameRefDto toWarehouse;
  final List<InterWarehouseTransferLineDetailsDto> details;

  const InterWarehouseTransferHeaderDetailsDto({
    required this.id,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.totalAmount,
    required this.totalQuantity,
    required this.documentType,
    required this.fromWarehouse,
    required this.toWarehouse,
    required this.details,
  });

  factory InterWarehouseTransferHeaderDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseTransferHeaderDetailsDto(
      id: json['id'] as String,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      documentType: json['documentType'] as int,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      fromWarehouse: NameRefDto.fromJson(
        json['fromWarehouse'] as Map<String, dynamic>,
      ),
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      details: (json['details'] as List<dynamic>)
          .map(
            (e) => InterWarehouseTransferLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }

  @override
  InterWarehouseTransferHeaderDetailsVm get toEntity {
    return InterWarehouseTransferHeaderDetailsVm(
      id: id,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      documentType: documentType,
      fromWarehouse: fromWarehouse,
      toWarehouse: toWarehouse,
      details: details.map((e) => e.toEntity).toList(),
    );
  }
}

class InterWarehouseTransferLineDetailsDto
    extends EntityConverter<InterWarehouseTransferLineDetailsVm> {
  final String id;
  final int lineNumber;
  final ProductShortDto product;
  final num quantity;
  final NameRefDto stockUnit;
  final num unitPrice;
  final num subTotal;
  final num netAmount;
  final NameRefDto? responsibilityCenter;
  final NameRefDto? project;
  final num? costPrice;
  final String? description;
  final String? batchId;
  final List<NameRefDto> serialNumbers;
  final List<NameRefDto> sizes;
  final List<NameRefDto> colors;

  const InterWarehouseTransferLineDetailsDto({
    required this.id,
    required this.lineNumber,
    required this.product,
    required this.quantity,
    required this.stockUnit,
    required this.unitPrice,
    required this.subTotal,
    required this.netAmount,
    this.responsibilityCenter,
    this.project,
    this.costPrice,
    this.description,
    this.batchId,
    required this.serialNumbers,
    required this.sizes,
    required this.colors,
  });

  @override
  InterWarehouseTransferLineDetailsVm get toEntity {
    return InterWarehouseTransferLineDetailsVm(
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
      costPrice: costPrice,
      description: description,
      batchId: batchId,
      serialNumbers: serialNumbers,
      sizes: sizes,
      colors: colors,
    );
  }

  factory InterWarehouseTransferLineDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return InterWarehouseTransferLineDetailsDto(
      id: json['id'] as String,
      lineNumber: json['lineNumber'] as int,
      product: ProductShortDto.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      quantity: json['quantity'] as num,
      stockUnit: NameRefDto.fromJson(json['stockUnit'] as Map<String, dynamic>),
      unitPrice: json['unitPrice'] as num,
      subTotal: json['subTotal'] as num,
      netAmount: json['netAmount'] as num,
      costPrice: json['costPrice'] as num?,
      responsibilityCenter: json['responsibilityCenter'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenter'] as Map<String, dynamic>,
            )
          : null,
      project: json['project'] != null
          ? NameRefDto.fromJson(json['project'] as Map<String, dynamic>)
          : null,
      description: json['description'] as String?,
      batchId: json['batchId'] as String?,
      serialNumbers: (json['serialNumberList'] as List<dynamic>)
          .map((e) => NameRefDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      sizes: (json['sizeList'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      colors: (json['colorList'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}
