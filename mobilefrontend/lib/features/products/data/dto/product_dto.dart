import 'package:collection/collection.dart';
import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/serial_number/serial_number_dto.dart';
import 'package:vaps_erp/features/product_definitions/domain/product_type.dart';
import 'package:vaps_erp/features/products/data/dto/price_dto.dart';
import 'package:vaps_erp/features/products/domain/entities/product.dart';
import 'package:vaps_erp/features/products/data/dto/product_unit_card_dto.dart';
import 'package:vaps_erp/features/taxes/data/tax_dto.dart';

class ProductDto extends EntityConverter<Product> {
  final String id;
  final String name;
  final String code;
  final String? colorGroupId;
  final String? sizeGroupId;
  final bool canBelowZero;
  final bool serialNumberTracking;
  final bool partialNumberTracking;
  final bool trackingByColor;
  final bool trackingBySize;
  final bool availableForOrder;
  final bool availableForSale;
  final bool availableForPurchase;
  final bool availableForReturn;
  final TaxDto? taxes;
  final TaxDto? exciseTax;
  final num? roadTax;
  final bool isDisabled;
  final bool oddOnly;
  final num? minLevel;
  final num? maxLevel;
  final List<PriceDto> prices;
  final num quantity;
  final int type;
  final Iterable<ProductUnitCardDto> units;
  final Iterable<ProductWarehouseDto> warehouses;
  final Iterable<SerialNumberDto>? serialNumbers;
  final Auditable auditable;

  const ProductDto({
    required this.id,
    required this.name,
    required this.code,
    this.colorGroupId,
    this.sizeGroupId,
    required this.canBelowZero,
    required this.serialNumberTracking,
    required this.partialNumberTracking,
    required this.trackingByColor,
    required this.trackingBySize,
    required this.availableForOrder,
    required this.availableForSale,
    required this.availableForPurchase,
    required this.availableForReturn,
    this.taxes,
    this.exciseTax,
    this.roadTax,
    required this.quantity,
    required this.isDisabled,
    required this.oddOnly,
    required this.minLevel,
    required this.maxLevel,
    required this.prices,
    required this.type,
    required this.units,
    required this.warehouses,
    this.serialNumbers,
    required this.auditable,
  });

  @override
  Product get toEntity {
    return Product(
      id: id,
      name: name,
      code: code,
      colorGroupId: colorGroupId,
      sizeGroupId: sizeGroupId,
      canBelowZero: canBelowZero,
      serialNumberTracking: serialNumberTracking,
      partialNumberTracking: partialNumberTracking,
      trackingByColor: trackingByColor,
      trackingBySize: trackingBySize,
      availableForOrder:
          warehouses.firstOrNull?.availableForOrder ?? availableForOrder,
      availableForSale:
          warehouses.firstOrNull?.availableForSale ?? availableForSale,
      availableForPurchase:
          warehouses.firstOrNull?.availableForPurchase ?? availableForPurchase,
      availableForReturn:
          warehouses.firstOrNull?.availableForReturn ?? availableForReturn,
      taxes: taxes?.toEntity,
      exciseTax: exciseTax?.toEntity,
      roadTax: roadTax,
      prices: prices.map((e) => e.toEntity).toList(),
      type: ProductType.fromCode(type),
      balance: quantity,
      isDisabled: isDisabled,
      oddOnly: oddOnly,
      minLevel: minLevel,
      maxLevel: maxLevel,
      units: units.map((e) => e.toEntity).toList(),
      warehouses: warehouses.map((e) => e.toEntity).toList(),
      serialNumbers: serialNumbers?.map((e) => e.toEntity).toList() ?? [],
      auditable: auditable,
    );
  }

  factory ProductDto.fromJson(
    Map<String, dynamic> json,
  ) => ProductDto(
    id: json['id'] as String,
    name: json['name'] as String,
    code: json['code'] as String,
    colorGroupId: json['colorGroupId'] as String?,
    sizeGroupId: json['sizeGroupId'] as String?,
    canBelowZero: json['canBelowZero'] as bool,
    serialNumberTracking: json['serialNumberTracking'] as bool,
    partialNumberTracking: json['partialNumberTracking'] as bool,
    trackingByColor: json['trackingByColor'] as bool,
    trackingBySize: json['trackingBySize'] as bool,
    availableForOrder: json['availableForOrder'] as bool,
    availableForSale: json['availableForSale'] as bool,
    availableForPurchase: json['availableForPurchase'] as bool,
    availableForReturn: json['availableForReturn'] as bool,
    taxes: json['taxes'] != null
        ? TaxDto.fromJson(json['taxes'] as Map<String, dynamic>)
        : null,
    exciseTax: json['exciseTax'] != null
        ? TaxDto.fromJson(json['exciseTax'] as Map<String, dynamic>)
        : null,
    roadTax: json['roadTax'] as num?,
    quantity: json['quantity'] as num,
    isDisabled: json['isDisabled'] as bool,
    oddOnly: json['oddOnly'] as bool,
    minLevel: json['minLevel'] as num?,
    maxLevel: json['maxLevel'] as num?,
    prices: (json['prices'] as List<dynamic>)
        .map((e) => PriceDto.fromJson(e as Map<String, dynamic>))
        .toList(),
    type: json['type'] as int,
    units: (json['stockUnitDtos'] as List<dynamic>)
        .map((e) => ProductUnitCardDto.fromJson(e as Map<String, dynamic>))
        .toList(),
    warehouses: (json['warehouseDtos'] as List<dynamic>)
        .map((e) => ProductWarehouseDto.fromJson(e as Map<String, dynamic>))
        .toList(),
    serialNumbers: json['serialNumberDtos'] != null
        ? (json['serialNumberDtos'] as List<dynamic>)
              .map((e) => SerialNumberDto.fromJson(e as Map<String, dynamic>))
              .toList()
        : null,
    auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
  );
}

class ProductWarehouseDto extends EntityConverter<ProductWarehouse> {
  final NameRefDto warehouse;
  final double? minLevel;
  final double? maxLevel;
  final bool? availableForOrder;
  final bool? availableForSale;
  final bool? availableForPurchase;
  final bool? availableForReturn;

  const ProductWarehouseDto({
    required this.warehouse,
    this.minLevel,
    this.maxLevel,
    this.availableForOrder,
    this.availableForSale,
    this.availableForPurchase,
    this.availableForReturn,
  });

  @override
  ProductWarehouse get toEntity => ProductWarehouse(
    warehouse: warehouse,
    // временное решение потому что бэкенд может вернуть null
    minLevel: minLevel ?? 0,
    // временное решение потому что бэкенд может вернуть null
    maxLevel: maxLevel ?? 0,
    // временное решение потому что бэкенд может вернуть null
    availableForOrder: availableForOrder ?? false,
    // временное решение потому что бэкенд может вернуть null
    availableForSale: availableForSale ?? false,
    // временное решение потому что бэкенд может вернуть null
    availableForPurchase: availableForPurchase ?? false,
    // временное решение потому что бэкенд может вернуть null
    availableForReturn: availableForReturn ?? false,
  );

  factory ProductWarehouseDto.fromJson(Map<String, dynamic> json) =>
      ProductWarehouseDto(
        warehouse: NameRefDto.fromJson(
          json['warehouse'] as Map<String, dynamic>,
        ),
        minLevel: (json['minLevel'] as num?)?.toDouble(),
        maxLevel: (json['maxLevel'] as num?)?.toDouble(),
        availableForOrder: json['availableForOrder'] as bool?,
        availableForSale: json['availableForSale'] as bool?,
        availableForPurchase: json['availableForPurchase'] as bool?,
        availableForReturn: json['availableForReturn'] as bool?,
      );
}

class ProductWarehouse {
  final NameRefDto warehouse;
  final double minLevel;
  final double maxLevel;
  final bool availableForOrder;
  final bool availableForSale;
  final bool availableForPurchase;
  final bool availableForReturn;

  const ProductWarehouse({
    required this.warehouse,
    required this.minLevel,
    required this.maxLevel,
    required this.availableForOrder,
    required this.availableForSale,
    required this.availableForPurchase,
    required this.availableForReturn,
  });
}
