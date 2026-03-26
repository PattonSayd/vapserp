import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class ProductGroupsData extends Equatable {
  final NameRef? mainGroup;
  final NameRef? subGroup;
  final NameRef? manufacturer;
  final NameRef? category;
  final NameRef? brand;
  final NameRef? shelf;

  const ProductGroupsData({
    this.mainGroup,
    this.subGroup,
    this.manufacturer,
    this.category,
    this.brand,
    this.shelf,
  });

  @override
  List<Object?> get props => [
    mainGroup,
    subGroup,
    manufacturer,
    category,
    brand,
    shelf,
  ];
}
