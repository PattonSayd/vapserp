import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/serial_number/serial_number.dart';

class SerialNumberDto extends EntityConverter<SerialNumber> {
  final String id;
  final String serialNumber;
  final NameRefDto stock;

  const SerialNumberDto({
    required this.id,
    required this.serialNumber,
    required this.stock,
  });

  factory SerialNumberDto.fromJson(Map<String, dynamic> json) {
    return SerialNumberDto(
      id: json['id'] as String,
      serialNumber: json['serialNumber'] as String,
      stock: NameRefDto.fromJson(json['stock']),
    );
  }

  @override
  SerialNumber get toEntity {
    return SerialNumber(
      id: id,
      serialNumber: serialNumber,
      stock: stock.toEntity,
    );
  }

  @override
  String toString() =>
      'SerialNumberDto(id: $id, serialNumber: $serialNumber, stock: $stock)';
}
