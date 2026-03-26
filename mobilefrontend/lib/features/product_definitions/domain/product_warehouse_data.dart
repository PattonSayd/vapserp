import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class ProductWarehouseData extends Equatable {
  final NameRef warehouse;
  final num? minLevel;
  final num? maxLevel;
  final bool? availableForOrder;
  final bool? availableForSale;
  final bool? availableForPurchase;
  final bool? availableForReturn;

  const ProductWarehouseData({
    required this.warehouse,
    this.minLevel,
    this.maxLevel,
    this.availableForOrder,
    this.availableForSale,
    this.availableForPurchase,
    this.availableForReturn,
  });

  Map<String, dynamic> toJson() {
    return {
      'warehouseId': warehouse.id,
      if (minLevel != null) 'minLevel': minLevel,
      if (maxLevel != null) 'maxLevel': maxLevel,
      if (availableForOrder != null) 'availableForOrder': availableForOrder,
      if (availableForSale != null) 'availableForSale': availableForSale,
      if (availableForPurchase != null)
        'availableForPurchase': availableForPurchase,
      if (availableForReturn != null) 'availableForReturn': availableForReturn,
    };
  }

  @override
  List<Object?> get props => [
    warehouse,
    minLevel,
    maxLevel,
    availableForOrder,
    availableForSale,
    availableForPurchase,
    availableForReturn,
  ];
}
