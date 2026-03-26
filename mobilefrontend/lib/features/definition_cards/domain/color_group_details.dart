import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/colors/domain/color_entity.dart';
import 'package:vaps_erp/features/products/domain/entities/product_group.dart';

@Deprecated('Is not used anymore, see ColorGroupDetails')
class ColorGroupDetailsOld extends Equatable {
  final String id;
  final ColorEntity color;
  final ProductGroup colorGroup;
  final Auditable auditable;

  const ColorGroupDetailsOld({
    required this.id,
    required this.color,
    required this.colorGroup,
    required this.auditable,
  });

  @override
  List<Object?> get props => [id, color, colorGroup, auditable];
}

class ColorGroupDetails extends Equatable {
  final String id;
  final List<NameRef> colors;
  final NameRef colorGroup;
  final Auditable auditable;

  const ColorGroupDetails({
    required this.id,
    required this.colors,
    required this.colorGroup,
    required this.auditable,
  });

  @override
  List<Object?> get props => [id, colors, colorGroup, auditable];
}
