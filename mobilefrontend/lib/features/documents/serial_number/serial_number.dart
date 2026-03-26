import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class SerialNumber {
  final String id;
  final String serialNumber;
  final NameRef stock;

  const SerialNumber({
    required this.id,
    required this.serialNumber,
    required this.stock,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SerialNumber &&
        other.id == id &&
        other.serialNumber == serialNumber &&
        other.stock == stock;
  }

  @override
  int get hashCode => id.hashCode ^ serialNumber.hashCode ^ stock.hashCode;
}
