import 'package:equatable/equatable.dart';

class BarcodeRequest extends Equatable {
  final String stockId;
  final String barcode;
  final int barcodeType;
  final String unitId;
  final String? sizeId;
  final String? colorId;

  const BarcodeRequest({
    required this.stockId,
    required this.barcode,
    required this.barcodeType,
    required this.unitId,
    this.sizeId,
    this.colorId,
  });

  Map<String, dynamic> toJson() {
    return {
      'stockId': stockId,
      'barcode': barcode,
      'barcodeType': barcodeType,
      'unitId': unitId,
      if (sizeId case final id) 'sizeId': id,
      if (colorId case final id) 'colorId': id,
    };
  }

  @override
  List<Object> get props => [stockId, barcode, barcodeType, unitId];
}
