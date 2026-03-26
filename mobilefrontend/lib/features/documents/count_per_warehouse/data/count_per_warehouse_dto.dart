import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/documents/count_per_warehouse/domain/count_per_warehouse.dart';

class CountPerWarehouseDto extends EntityConverter<CountPerWarehouse> {
  final String id;
  final String name;
  final double totalIn;
  final double totalOut;
  final double balance;

  const CountPerWarehouseDto({
    required this.id,
    required this.name,
    required this.totalIn,
    required this.totalOut,
    required this.balance,
  });

  @override
  CountPerWarehouse get toEntity {
    return CountPerWarehouse(
      id: id,
      name: name,
      totalIn: totalIn,
      totalOut: totalOut,
      balance: balance,
    );
  }

  factory CountPerWarehouseDto.fromJsonColor(Map<String, dynamic> json) {
    return CountPerWarehouseDto(
      id: json['colorId'] as String,
      name: json['colorName'] as String,
      totalIn: (json['totalIn'] as num).toDouble(),
      totalOut: (json['totalOut'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
    );
  }

  factory CountPerWarehouseDto.fromJsonSize(Map<String, dynamic> json) {
    return CountPerWarehouseDto(
      id: json['sizeId'] as String,
      name: json['sizeName'] as String,
      totalIn: (json['totalIn'] as num).toDouble(),
      totalOut: (json['totalOut'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
    );
  }

  static Iterable<CountPerWarehouseDto> asIterableColors(Object? json) =>
      (json as Iterable<dynamic>).map<CountPerWarehouseDto>(
        (json) => CountPerWarehouseDto.fromJsonColor(
          json as Map<String, dynamic>,
        ),
      );

  static Iterable<CountPerWarehouseDto> asIterableSizes(Object? json) =>
      (json as Iterable<dynamic>).map<CountPerWarehouseDto>(
        (json) => CountPerWarehouseDto.fromJsonSize(
          json as Map<String, dynamic>,
        ),
      );
}

class ColorSizePerWarehouseDto extends EntityConverter<ColorSizePerWarehouse> {
  final String colorId;
  final String colorName;
  final String sizeId;
  final String sizeName;
  final double totalIn;
  final double totalOut;
  final double balance;

  const ColorSizePerWarehouseDto({
    required this.colorId,
    required this.colorName,
    required this.sizeId,
    required this.sizeName,
    required this.totalIn,
    required this.totalOut,
    required this.balance,
  });

  @override
  ColorSizePerWarehouse get toEntity {
    return ColorSizePerWarehouse(
      colorId: colorId,
      colorName: colorName,
      sizeId: sizeId,
      sizeName: sizeName,
      totalIn: totalIn,
      totalOut: totalOut,
      balance: balance,
    );
  }

  factory ColorSizePerWarehouseDto.fromJson(Map<String, dynamic> json) {
    return ColorSizePerWarehouseDto(
      colorId: json['colorId'] as String,
      colorName: json['colorName'] as String,
      sizeId: json['sizeId'] as String,
      sizeName: json['sizeName'] as String,
      totalIn: (json['totalIn'] as num).toDouble(),
      totalOut: (json['totalOut'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
    );
  }

  static Iterable<ColorSizePerWarehouseDto> asIterable(Object? json) =>
      (json as Iterable<dynamic>).map<ColorSizePerWarehouseDto>(
        (json) => ColorSizePerWarehouseDto.fromJson(
          json as Map<String, dynamic>,
        ),
      );
}
