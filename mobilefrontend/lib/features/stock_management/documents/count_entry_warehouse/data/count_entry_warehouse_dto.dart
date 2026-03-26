import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/data/dto/product_short_dto.dart';
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/domain/count_entry_warehouse_vm.dart';

class CountEntryWarehouseHeaderDetailsDto
    extends EntityConverter<CountEntryWarehouseHeaderDetailsVm> {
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
  final List<CountEntryWarehouseLineDetailsDto> details;
  final Auditable auditable;

  const CountEntryWarehouseHeaderDetailsDto({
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

  factory CountEntryWarehouseHeaderDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CountEntryWarehouseHeaderDetailsDto(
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
            (e) => CountEntryWarehouseLineDetailsDto.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  CountEntryWarehouseHeaderDetailsVm get toEntity {
    return CountEntryWarehouseHeaderDetailsVm(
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

  bool _allSameWarehouse(List<CountEntryWarehouseLineDetailsDto> details) {
    final firstId = details.first.toWarehouse.id;
    return details.every((d) => d.toWarehouse.id == firstId);
  }
}

class CountEntryWarehouseLineDetailsDto
    extends EntityConverter<CountEntryWarehouseLineDetailsVm> {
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
  final NameRefDto expenses;
  final String? description;
  final String? batchId;
  final List<NameRefDto> serialNumbers;
  final List<NameRefDto> sizes;
  final List<NameRefDto> colors;

  const CountEntryWarehouseLineDetailsDto({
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
    required this.expenses,
    this.description,
    this.batchId,
    required this.serialNumbers,
    required this.sizes,
    required this.colors,
  });

  @override
  CountEntryWarehouseLineDetailsVm get toEntity {
    return CountEntryWarehouseLineDetailsVm(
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
      expenses: expenses,
      toWarehouse: toWarehouse,
      description: description,
      batchId: batchId,
      serialNumbers: serialNumbers,
      sizes: sizes,
      colors: colors,
    );
  }

  factory CountEntryWarehouseLineDetailsDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CountEntryWarehouseLineDetailsDto(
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
      expenses: NameRefDto.fromJson(json['expense'] as Map<String, dynamic>),
      toWarehouse: NameRefDto.fromJson(
        json['toWarehouse'] as Map<String, dynamic>,
      ),
      description: json['description'] as String?,
      batchId: json['batchId'] as String?,
      serialNumbers: (json['serialNumbers'] as List<dynamic>)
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
