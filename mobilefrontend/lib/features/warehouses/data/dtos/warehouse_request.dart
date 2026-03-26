import 'package:equatable/equatable.dart';

class WarehouseRequest extends Equatable {
  final String name;
  final int type;
  final String? respCenterId;
  final String? telNumber;
  final String? address;
  final String? longitude;
  final String? latitude;
  final double totalArea;
  final double totalVolume;
  final int warehouseEnum;

  const WarehouseRequest({
    required this.name,
    required this.type,
    this.respCenterId,
    this.telNumber,
    this.address,
    this.longitude,
    this.latitude,
    required this.totalArea,
    required this.totalVolume,
    required this.warehouseEnum,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'type': type,
      if (respCenterId case final String id?) 'responsibilityCenterId': id,
      if (telNumber case final String tel when tel.isNotEmpty) 'telNumber': tel,
      if (address case final String addr when addr.isNotEmpty) 'address': addr,
      if (latitude case final String lat when lat.isNotEmpty) 'latitude': lat,
      if (longitude case final String lng when lng.isNotEmpty) 'longitude': lng,
      'totalArea': totalArea,
      'totalVolume': totalVolume,
      'warehouseEnum': warehouseEnum,
    };
  }

  @override
  List<Object?> get props => [
    name,
    type,
    respCenterId,
    telNumber,
    address,
    longitude,
    latitude,
    totalArea,
    totalVolume,
    warehouseEnum,
  ];
}
