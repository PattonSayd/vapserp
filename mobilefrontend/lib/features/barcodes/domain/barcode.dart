import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class Barcode extends Equatable {
  final String id;
  final String barcode;
  final BarcodeType barcodeType;
  final NameRef stock;
  final NameRef unit;
  final NameRef? size;
  final NameRef? color;
  final Auditable auditable;

  const Barcode({
    required this.id,
    required this.barcode,
    required this.barcodeType,
    required this.stock,
    required this.unit,
    this.size,
    this.color,
    required this.auditable,
  });

  Barcode copyWith({
    String? id,
    String? barcode,
    BarcodeType? barcodeType,
    NameRef? stock,
    NameRef? unit,
    NameRef? size,
    NameRef? color,
    Auditable? auditable,
  }) {
    return Barcode(
      id: id ?? this.id,
      barcode: barcode ?? this.barcode,
      barcodeType: barcodeType ?? this.barcodeType,
      stock: stock ?? this.stock,
      unit: unit ?? this.unit,
      size: size ?? this.size,
      color: color ?? this.color,
      auditable: auditable ?? this.auditable,
    );
  }

  @override
  List<Object?> get props => [
    id,
    barcode,
    stock,
    unit,
    barcodeType,
    auditable,
    size,
    color,
  ];
}

enum BarcodeType {
  ean13(0),
  ean8(1),
  ascii(2),
  code128(3),
  itf14(4),
  upca(5),
  upce(6);

  final int code;

  const BarcodeType(this.code);

  static BarcodeType fromCode(int code) => BarcodeType.values.firstWhere(
    (e) => e.code == code,
    orElse: () =>
        throw ArgumentError.value('unsupported code', code.toString()),
  );
}
