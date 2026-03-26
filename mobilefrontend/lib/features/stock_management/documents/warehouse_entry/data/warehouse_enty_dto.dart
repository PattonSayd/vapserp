import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/domain/warehouse_entry_vm.dart';

class WarehouseEntryHeaderDetailsDto
    extends EntityConverter<WarehouseEntryHeaderDetailsVm> {
  final String id;
  final String? movementGroup1;
  final String? movementGroup2;
  final String? movementGroup3;
  final String documentSerial;
  final num documentNumber;
  final String? externalDocumentNumber;
  final String documentDate;
  final String? externalDocumentDate;
  final num totalAmount;
  final num totalQuantity;
  final List<WarehouseEntryLineDetailsDto> details;
  final Auditable auditable;

  const WarehouseEntryHeaderDetailsDto({
    required this.id,
    this.movementGroup1,
    this.movementGroup2,
    this.movementGroup3,
    required this.documentSerial,
    required this.documentNumber,
    this.externalDocumentNumber,
    required this.documentDate,
    this.externalDocumentDate,
    required this.totalAmount,
    required this.totalQuantity,
    required this.details,
    required this.auditable,
  });

  factory WarehouseEntryHeaderDetailsDto.fromJson(Map<String, dynamic> json) {
    return WarehouseEntryHeaderDetailsDto(
      id: json['id'] as String,
      movementGroup1: json['movementGroup1'] as String?,
      movementGroup2: json['movementGroup2'] as String?,
      movementGroup3: json['movementGroup3'] as String?,
      documentSerial: json['documentSerial'] as String,
      documentNumber: json['documentNumber'] as num,
      externalDocumentNumber: json['externalDocumentNumber'] as String?,
      documentDate: json['documentDate'] as String,
      externalDocumentDate: json['externalDocumentDate'] as String?,
      totalAmount: json['totalAmount'] as num,
      totalQuantity: json['totalQuantity'] as num,
      details: (json['details'] as List<dynamic>)
          .map(
            (e) => WarehouseEntryLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  WarehouseEntryHeaderDetailsVm get toEntity {
    return WarehouseEntryHeaderDetailsVm(
      id: id,
      movementGroup1: movementGroup1,
      movementGroup2: movementGroup2,
      movementGroup3: movementGroup3,
      documentSerial: documentSerial,
      documentNumber: documentNumber,
      externalDocumentNumber: externalDocumentNumber,
      documentDate: documentDate,
      externalDocumentDate: externalDocumentDate,
      totalAmount: totalAmount,
      totalQuantity: totalQuantity,
      toWarehouse: _allSameWarehouse(details)
          ? details.first.toWarehouse
          : null,
      details: details.map((e) => e.toEntity).toList(),
      auditable: auditable,
    );
  }

  bool _allSameWarehouse(List<WarehouseEntryLineDetailsDto> details) {
    final firstId = details.first.toWarehouse.id;
    return details.every((d) => d.toWarehouse.id == firstId);
  }
}

class WarehouseEntryLineDetailsDto
    extends EntityConverter<WarehouseEntryLineDetailsVm> {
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
  final NameRefDto toWarehouse;
  final num costPrice;
  // final num netWeight;
  final String? description;
  final String? batchId;
  final List<NameRefDto> serialNumbers;
  final List<NameRefDto> sizes;
  final List<NameRefDto> colors;

  const WarehouseEntryLineDetailsDto({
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
    required this.costPrice,
    required this.toWarehouse,
    // required this.netWeight,
    this.description,
    this.batchId,
    required this.serialNumbers,
    required this.sizes,
    required this.colors,
  });

  @override
  WarehouseEntryLineDetailsVm get toEntity {
    return WarehouseEntryLineDetailsVm(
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
      toWarehouse: toWarehouse,
      description: description,
      batchId: batchId,
      serialNumbers: serialNumbers,
      sizes: sizes,
      colors: colors,
    );
  }

  factory WarehouseEntryLineDetailsDto.fromJson(Map<String, dynamic> json) {
    return WarehouseEntryLineDetailsDto(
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
      costPrice: json['costPrice'] as num,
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
      // netWeight: json['netWeight'] as num,
      description: json['description'] as String?,
      batchId: json['batchId'] as String?,
      serialNumbers: (json['serials'] as List<dynamic>)
          .map((e) => NameRefDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      sizes: (json['sizes'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      colors: (json['colors'] as List<dynamic>)
          .map(
            (e) => NameRefDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}
