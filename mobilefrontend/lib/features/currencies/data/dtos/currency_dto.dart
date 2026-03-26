import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';

class CurrencyDto extends EntityConverter<Currency> {
  final String id;
  final String code;
  final String name;
  final String symbol;
  final int? exchangeRateToBase;

  const CurrencyDto({
    required this.id,
    required this.code,
    required this.name,
    required this.symbol,
    this.exchangeRateToBase,
  });

  factory CurrencyDto.fromJson(Map<String, dynamic> json) => CurrencyDto(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    symbol: json['symbol'] as String,
    exchangeRateToBase: json['exchangeRateToBase'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'code': code,
    'name': name,
    'symbol': symbol,
    'exchangeRateToBase': exchangeRateToBase,
  };

  @override
  Currency get toEntity {
    return Currency(
      id: id,
      code: code,
      name: name,
      symbol: symbol,
      exchangeRateToBase: exchangeRateToBase,
    );
  }

  factory CurrencyDto.fromEntity(Currency currency) {
    return CurrencyDto(
      id: currency.id,
      code: currency.code,
      name: currency.name,
      symbol: currency.symbol,
      exchangeRateToBase: currency.exchangeRateToBase,
    );
  }
}
