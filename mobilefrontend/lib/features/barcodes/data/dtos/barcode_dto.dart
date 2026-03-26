import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/barcodes/domain/barcode.dart';

class BarcodeDto extends EntityConverter<Barcode> {
  final String id;
  final String barcode;
  final NameRefDto stock;
  final NameRefDto unit;
  final int type;
  final NameRefDto? size;
  final NameRefDto? color;
  final Auditable auditable;

  const BarcodeDto({
    required this.id,
    required this.barcode,
    required this.stock,
    required this.unit,
    required this.type,
    required this.auditable,
    this.size,
    this.color,
  });

  @override
  Barcode get toEntity => Barcode(
    id: id,
    barcode: barcode,
    stock: stock.toEntity,
    unit: unit.toEntity,
    size: size?.toEntity,
    color: color?.toEntity,
    barcodeType: BarcodeType.fromCode(type),
    auditable: auditable,
  );

  factory BarcodeDto.fromJson(Map<String, dynamic> json) {
    return BarcodeDto(
      id: json['id'] as String,
      barcode: json['barcode'] as String,
      stock: NameRefDto.fromJson(json['stock'] as Map<String, dynamic>),
      unit: NameRefDto.fromJson(json['unit'] as Map<String, dynamic>),
      type: json['barcodeType'] as int,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
      size: json['size'] != null
          ? NameRefDto.fromJson(json['size'] as Map<String, dynamic>)
          : null,
      color: json['color'] != null
          ? NameRefDto.fromJson(json['color'] as Map<String, dynamic>)
          : null,
    );
  }
}
