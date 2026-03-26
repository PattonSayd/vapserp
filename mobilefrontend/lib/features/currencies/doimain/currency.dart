import 'package:equatable/equatable.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';

class Currency extends Equatable implements DisplayName {
  final String id;
  final String code;
  final String name;
  final String symbol;
  final int? exchangeRateToBase;

  const Currency({
    required this.id,
    required this.code,
    required this.name,
    required this.symbol,
    this.exchangeRateToBase,
  });

  const Currency.empty()
    : id = '',
      code = '',
      name = '',
      symbol = '',
      exchangeRateToBase = null;

  @override
  String get displayName => symbol;

  @override
  List<Object?> get props => [
    id,
    code,
    name,
    symbol,
    exchangeRateToBase,
  ];
}
