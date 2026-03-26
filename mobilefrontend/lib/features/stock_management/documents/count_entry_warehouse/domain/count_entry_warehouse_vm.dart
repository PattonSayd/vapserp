import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/products/domain/entities/product_short.dart';

class CountEntryWarehouseHeaderDetailsVm {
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
  final NameRefDto? toWarehouse;
  final List<CountEntryWarehouseLineDetailsVm> details;
  final Auditable auditable;

  const CountEntryWarehouseHeaderDetailsVm({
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
    this.toWarehouse,
    required this.details,
    required this.auditable,
  });

  bool get allSameWarehouse => toWarehouse != null;
}

class CountEntryWarehouseLineDetailsVm {
  final String id;
  final int lineNumber;
  final ProductShort product;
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

  const CountEntryWarehouseLineDetailsVm({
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
    required this.expenses,
    required this.toWarehouse,
    this.description,
    this.batchId,
    required this.serialNumbers,
    required this.sizes,
    required this.colors,
  });
}
