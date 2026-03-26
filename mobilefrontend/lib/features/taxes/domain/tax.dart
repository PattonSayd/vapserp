import 'package:equatable/equatable.dart';

class TaxBo with EquatableMixin {
  final String id;
  final String name;
  final num? taxValue;
  final TaxType? taxType;

  const TaxBo({
    required this.id,
    required this.name,
    required this.taxValue,
    required this.taxType,
  });

  @override
  List<Object?> get props => [id, name, taxValue, taxType];
}

enum TaxType {
  vat,
  excise,
  withholdingTax;

  const TaxType();

  static TaxType fromIndex(int value) {
    return TaxType.values.firstWhere(
      (e) => e.index == value,
      orElse: () => throw ArgumentError('Invalid TaxType value: $value'),
    );
  }
}
