import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class ProductParametersData extends Equatable {
  final NameRef tax;
  final double? margin;
  final double? minLevel;
  final double? maxLevel;
  final bool? canBelowZero;
  final bool? weightProduct;
  final bool? oddOnly;
  final bool? serialNumberTracking;
  final bool? useExpiredDate;
  final bool? trackingPartialNumber;
  final bool? trackingByColor;
  final bool? trackingBySize;
  final bool? availableForOrder;
  final bool? availableForSale;
  final bool? availableForPurchase;
  final bool? availableForReturn;
  final bool? isDisabled;

  const ProductParametersData({
    required this.tax,
    this.margin,
    this.minLevel,
    this.maxLevel,
    this.canBelowZero,
    this.weightProduct,
    this.oddOnly,
    this.trackingPartialNumber,
    this.serialNumberTracking,
    this.useExpiredDate,
    this.trackingByColor,
    this.trackingBySize,
    this.availableForOrder,
    this.availableForSale,
    this.availableForPurchase,
    this.availableForReturn,
    this.isDisabled,
  });

  @override
  List<Object?> get props => [
    tax,
    margin,
    minLevel,
    maxLevel,
    canBelowZero,
    weightProduct,
    oddOnly,
    trackingPartialNumber,
    serialNumberTracking,
    useExpiredDate,
    trackingByColor,
    trackingBySize,
    availableForOrder,
    availableForSale,
    availableForPurchase,
    availableForReturn,
    isDisabled,
  ];
}
