import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/barcodes/domain/barcode.dart';

class ProductBarcodeData extends Equatable {
  final String barcode;
  final BarcodeType barcodeType;
  final NameRef unitId;
  final NameRef? colorId;
  final NameRef? sizeId;

  const ProductBarcodeData({
    required this.barcode,
    required this.barcodeType,
    required this.unitId,
    this.colorId,
    this.sizeId,
  });

  Map<String, dynamic> toJson() {
    return {
      'barcode': barcode,
      'barcodeType': barcodeType.index,
      'unitId': unitId.id,
      if (colorId != null) 'colorId': colorId!.id,
      if (sizeId != null) 'sizeId': sizeId!.id,
    };
  }

  @override
  List<Object?> get props => [
    barcode,
    barcodeType,
    unitId,
    colorId,
    sizeId,
  ];
}
