import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/currencies/data/dtos/currency_dto.dart';
import 'package:vaps_erp/features/settings/domain/remote_settins.dart';

class RemoteSettingsDto extends EntityConverter<RemoteSettingsBo> {
  final String id;
  final CurrencyDto defaultCurrency;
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

  const RemoteSettingsDto({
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

  @override
  RemoteSettingsBo get toEntity {
    return RemoteSettingsBo(
      id: id,
      defaultCurrency: defaultCurrency.toEntity,
      decimalPlaces: decimalPlaces,
      tax: tax,
      industry: industry,
      costingMethod: costingMethod,
      dateFormat: dateFormat,
      country: country,
      city: city,
      region: region,
      address: address,
      brandColor: brandColor,
    );
  }

  factory RemoteSettingsDto.fromEntity(RemoteSettingsBo entity) {
    return RemoteSettingsDto(
      id: entity.id,
      defaultCurrency: CurrencyDto.fromEntity(entity.defaultCurrency),
      decimalPlaces: entity.decimalPlaces,
      tax: entity.tax,
      industry: entity.industry,
      costingMethod: entity.costingMethod,
      dateFormat: entity.dateFormat,
      country: entity.country,
      city: entity.city,
      region: entity.region,
      address: entity.address,
      brandColor: entity.brandColor,
    );
  }

  factory RemoteSettingsDto.fromJson(Map<String, dynamic> json) {
    return RemoteSettingsDto(
      id: json['id'] as String,
      defaultCurrency: CurrencyDto.fromJson(json['defaultCurrency']),
      decimalPlaces: json['decimalPlaces'] as int,
      tax: json['tax'] as num,
      industry: json['industry'] as String,
      costingMethod: json['costingMethod'] as int,
      dateFormat: json['dateFormat'] as String,
      country: json['country'] as String?,
      city: json['city'] as String?,
      region: json['region'] as String?,
      address: json['address'] as String?,
      brandColor: json['brandColor'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'defaultCurrency': defaultCurrency.toJson(),
      'decimalPlaces': decimalPlaces,
      'tax': tax,
      'industry': industry,
      'costingMethod': costingMethod,
      'dateFormat': dateFormat,
      'country': country,
      'city': city,
      'region': region,
      'address': address,
      'brandColor': brandColor,
    };
  }
}
