import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class AddressDto extends EntityConverter<AddressVm> {
  final String id;
  final int addressNo;
  final String address;
  final NameRefDto? country;
  final NameRefDto? city;
  final NameRefDto? district;
  final String? street;
  final String? buildingNumber;
  final String? latitude;
  final String? longitude;
  final String? postalCode;
  final NameRefDto customer;
  final NameRefDto? storeBranch;
  final Auditable auditable;

  const AddressDto({
    required this.id,
    required this.addressNo,
    required this.address,
    this.country,
    this.city,
    this.district,
    this.street,
    this.buildingNumber,
    this.latitude,
    this.longitude,
    this.postalCode,
    required this.customer,
    this.storeBranch,
    required this.auditable,
  });

  factory AddressDto.fromJson(Map<String, dynamic> json) {
    return AddressDto(
      id: json['id'] as String,
      addressNo: json['addressNo'] as int,
      address: json['address'] as String,
      country: json['country'] != null
          ? NameRefDto.fromJson(json['country'] as Map<String, dynamic>)
          : null,
      city: json['city'] != null
          ? NameRefDto.fromJson(json['city'] as Map<String, dynamic>)
          : null,
      district: json['district'] != null
          ? NameRefDto.fromJson(json['district'] as Map<String, dynamic>)
          : null,
      street: json['street'] as String?,
      buildingNumber: json['buildingNumber'] as String?,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      postalCode: json['postalCode'] as String?,
      customer: NameRefDto.fromJson(json['customer'] as Map<String, dynamic>),
      storeBranch: json['storeBranch'] != null
          ? NameRefDto.fromJson(json['storeBranch'] as Map<String, dynamic>)
          : null,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  AddressVm get toEntity => AddressVm(
    id: id,
    addressNo: addressNo,
    address: address,
    country: country,
    city: city,
    district: district,
    street: street,
    buildingNumber: buildingNumber,
    latitude: latitude,
    longitude: longitude,
    postalCode: postalCode,
    customer: customer,
    storeBranch: storeBranch,
    auditable: auditable,
  );
}

class AddressVm {
  final String id;
  final int addressNo;
  final String address;
  final NameRefDto? country;
  final NameRefDto? city;
  final NameRefDto? district;
  final String? street;
  final String? buildingNumber;
  final String? latitude;
  final String? longitude;
  final String? postalCode;
  final NameRefDto customer;
  final NameRefDto? storeBranch;
  final Auditable auditable;

  const AddressVm({
    required this.id,
    required this.addressNo,
    required this.address,
    this.country,
    this.city,
    this.district,
    this.street,
    this.buildingNumber,
    this.latitude,
    this.longitude,
    this.postalCode,
    required this.customer,
    this.storeBranch,
    required this.auditable,
  });
}
