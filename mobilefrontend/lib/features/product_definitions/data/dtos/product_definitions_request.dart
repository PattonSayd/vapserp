import 'package:vaps_erp/features/product_definitions/domain/product_barcode_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_currency_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_unit_data.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_warehouse_data.dart';

class ProductDefinitionsRequest {
  // Обязательные поля
  final String name;
  final String code;
  final int type;
  final List<ProductUnitData> stockUnits;

  // Опциональные поля
  final String? shortName;
  final String? foreignName;
  final String? mainGroupId;
  final String? subGroupId;
  final String? manufacturerId;
  final String? categoryId;
  final String? colorGroupId;
  final String? sizeGroupId;
  final String? brandId;
  final String? taxId;
  final String? shelfId;
  final String? eTaxId;
  final bool? canBelowZero;
  final bool? weightProduct;
  final bool? serialNumberTracking;
  final bool? trackingPartialNumber;
  final bool? trackingByColor;
  final bool? trackingBySize;
  final bool? availableForOrder;
  final bool? availableForSale;
  final bool? availableForPurchase;
  final bool? availableForReturn;
  final bool? oddOnly;
  final bool? useExpiredDate;
  final double? margin;
  final double? minLevel;
  final double? maxLevel;
  final bool? isDisabled;
  final List<ProductBarcodeData>? barcodes;
  final List<ProductWarehouseData>? warehouses;
  final List<ProductPriceData>? prices;

  const ProductDefinitionsRequest({
    required this.name,
    required this.code,
    required this.type,
    required this.stockUnits,
    this.shortName,
    this.foreignName,
    this.mainGroupId,
    this.subGroupId,
    this.manufacturerId,
    this.categoryId,
    this.colorGroupId,
    this.sizeGroupId,
    this.brandId,
    this.taxId,
    this.shelfId,
    this.eTaxId,
    this.canBelowZero,
    this.weightProduct,
    this.serialNumberTracking,
    this.trackingPartialNumber,
    this.trackingByColor,
    this.trackingBySize,
    this.availableForOrder,
    this.availableForSale,
    this.availableForPurchase,
    this.availableForReturn,
    this.oddOnly,
    this.useExpiredDate,
    this.margin,
    this.minLevel,
    this.maxLevel,
    this.isDisabled,
    this.barcodes,
    this.warehouses,
    this.prices,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'code': code,
      'type': type,
      'stockUnits': stockUnits.map((e) => e.toJson()).toList(),
      if (shortName != null) 'shortName': shortName,
      if (foreignName != null) 'foreignName': foreignName,
      if (mainGroupId != null) 'mainGroupId': mainGroupId,
      if (subGroupId != null) 'subGroupId': subGroupId,
      if (manufacturerId != null) 'manufacturerId': manufacturerId,
      if (categoryId != null) 'categoryId': categoryId,
      if (colorGroupId != null) 'colorGroupId': colorGroupId,
      if (sizeGroupId != null) 'sizeGroupId': sizeGroupId,
      if (brandId != null) 'brandId': brandId,
      if (taxId != null) 'taxId': taxId,
      if (shelfId != null) 'shelfId': shelfId,
      if (eTaxId != null) 'eTaxId': eTaxId,
      if (canBelowZero != null) 'canBelowZero': canBelowZero,
      if (weightProduct != null) 'weightProduct': weightProduct,
      if (serialNumberTracking != null)
        'serialNumberTracking': serialNumberTracking,
      if (trackingPartialNumber != null)
        'trackingPartialNumber': trackingPartialNumber,
      if (trackingByColor != null) 'trackingByColor': trackingByColor,
      if (trackingBySize != null) 'trackingBySize': trackingBySize,
      if (availableForOrder != null) 'availableForOrder': availableForOrder,
      if (availableForSale != null) 'availableForSale': availableForSale,
      if (availableForPurchase != null)
        'availableForPurchase': availableForPurchase,
      if (availableForReturn != null) 'availableForReturn': availableForReturn,
      if (oddOnly != null) 'oddOnly': oddOnly,
      if (useExpiredDate != null) 'useExpiredDate': useExpiredDate,
      if (margin != null) 'margin': margin,
      if (minLevel != null) 'minLevel': minLevel,
      if (maxLevel != null) 'maxLevel': maxLevel,
      if (isDisabled != null) 'isDisabled': isDisabled,
      if (barcodes case final barcodes?)
        'barcodes': barcodes.map((e) => e.toJson()).toList(),
      if (warehouses case final warehouses?)
        'warehouses': warehouses.map((e) => e.toJson()).toList(),
      if (prices case final prices?)
        'prices': prices.map((e) => e.toJson()).toList(),
    };
  }
}
