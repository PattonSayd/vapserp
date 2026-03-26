import 'package:vaps_erp/core/extensions/num_extension.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';

class RemoteSettingsBo {
  final String id;
  final Currency defaultCurrency;
  final int decimalPlaces;
  final num tax;
  final String industry;
  final int costingMethod;
  final String dateFormat;
  final String? country;
  final String? city;
  final String? region;
  final String? address;
  final String? brandColor;

  String toFixedString(num value) {
    return value.toFixedOrInt(decimalPlaces);
  }

  const RemoteSettingsBo({
    required this.id,
    required this.defaultCurrency,
    required this.decimalPlaces,
    required this.tax,
    required this.industry,
    required this.costingMethod,
    required this.dateFormat,
    this.country,
    this.city,
    this.region,
    this.address,
    this.brandColor,
  });
}
