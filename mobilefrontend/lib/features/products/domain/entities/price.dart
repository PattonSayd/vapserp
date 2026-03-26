import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class Price with EquatableMixin {
  final String id;
  final NameRef stock;
  final NameRef priceType;
  final NameRef unit;
  final NameRef? currency;
  final double price;
  final Auditable auditable;

  const Price({
    required this.id,
    required this.stock,
    required this.priceType,
    required this.unit,
    this.currency,
    required this.price,
    required this.auditable,
  });

  @override
  List<Object?> get props => [
    id,
    stock,
    priceType,
    unit,
    currency,
    price,
    auditable,
  ];
}
