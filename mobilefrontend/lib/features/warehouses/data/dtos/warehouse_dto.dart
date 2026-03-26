import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/warehouses/domain/warehouse.dart';

class WarehouseDto extends EntityConverter<Warehouse> {
  final String id;
  final String name;
  final int type;
  final NameRefDto? responsibilityCenter;
  final String? telNumber;
  final String? address;
  final String? longitude;
  final String? latitude;
  final double? totalArea;
  final double? totalVolume;
  final int warehouseEnum;
  final Auditable auditable;

  const WarehouseDto({
    required this.id,
    required this.name,
    required this.type,
    required this.auditable,
    this.responsibilityCenter,
    this.telNumber,
    this.address,
    this.longitude,
    this.latitude,
    required this.totalArea,
    required this.totalVolume,
    required this.warehouseEnum,
  });

  factory WarehouseDto.fromJson(Map<String, dynamic> json) {
    return WarehouseDto(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as int,
      responsibilityCenter: json['responsibilityCenter'] != null
          ? NameRefDto.fromJson(
              json['responsibilityCenter'] as Map<String, dynamic>,
            )
          : null,
      telNumber: json['telNumber'] as String?,
      address: json['address'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      totalArea: (json['totalArea'] as num?)?.toDouble(),
      totalVolume: (json['totalVolume'] as num?)?.toDouble(),
      warehouseEnum: json['warehouseEnum'] as int,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  Warehouse get toEntity => Warehouse(
    id: id,
    name: name,
    type: WarehouseType.fromCode(type),
    responsibilityCenter: responsibilityCenter?.toEntity,
    telNumber: telNumber,
    address: address,
    longitude: longitude,
    latitude: latitude,
    totalArea: totalArea ?? 0, // TODO fix
    totalVolume: totalVolume ?? 0, // TODO fix
    warehousePolicy: WarehousePolicy.fromCode(warehouseEnum),
    auditable: auditable,
  );

  // Map<String, dynamic> toJsonForCreate() {
  //   return {
  //     'name': name,
  //     'type': type,
  //     if (responsibilityCenter case final id?) 'responsibilityCenterId': id,
  //     if (telNumber case final tel?) 'telNumber': tel,
  //     if (address case final address?) 'address': address,
  //     if (latitude case final lat?) 'latitude': lat,
  //     if (longitude case final lng?) 'longitude': lng,
  //     'totalArea': totalArea,
  //     'totalVolume': totalVolume,
  //     'warehouseEnum': warehouseEnum,
  //   };
  // }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'responsibilityCenter': responsibilityCenter,
      'telNumber': telNumber,
      'address': address,
      'longitude': longitude,
      'latitude': latitude,
      'totalArea': totalArea,
      'totalVolume': totalVolume,
      'warehouseEnum': warehouseEnum,
    };
  }

  @override
  String toString() {
    return 'WarehouseDto(id: $id, name: $name, type: $type, '
        'responsibilityCenter: $responsibilityCenter, telNumber: $telNumber, '
        'address: $address, longitude: $longitude, latitude: $latitude, '
        'totalArea: $totalArea, totalVolume: $totalVolume, '
        'warehouseEnum: $warehouseEnum, auditable: $auditable)';
  }
}
