import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/colors/data/dtos/color_dto.dart';
import 'package:vaps_erp/features/definition_cards/domain/color_group_details.dart';
import 'package:vaps_erp/features/products/data/dto/product_group_dto.dart';

@Deprecated('Is not used anymore, see ColorGroupDetailsDto')
// поменялся api response
class ColorGroupDetailsDtoOld extends Equatable
    implements EntityConverter<ColorGroupDetailsOld> {
  final String id;
  final ColorDto color;
  final ProductGroupDto colorGroup;
  final Auditable auditable;

  const ColorGroupDetailsDtoOld({
    required this.id,
    required this.color,
    required this.colorGroup,
    required this.auditable,
  });

  factory ColorGroupDetailsDtoOld.fromJson(Map<String, dynamic> json) {
    return ColorGroupDetailsDtoOld(
      id: json['id'] as String,
      color: ColorDto.fromJson(json['color']),
      colorGroup: ProductGroupDto.fromJson(json['colorGroup']),
      auditable: Auditable.fromJson(json['auditable']),
    );
  }

  @override
  List<Object?> get props => [id, color, colorGroup, auditable];

  @override
  ColorGroupDetailsOld get toEntity => ColorGroupDetailsOld(
    id: id,
    color: color.toEntity,
    colorGroup: colorGroup.toEntity,
    auditable: auditable,
  );
}

class ColorGroupDetailsDto implements EntityConverter<ColorGroupDetails> {
  final String id;
  final List<NameRefDto> colors;
  final NameRefDto colorGroup;
  final Auditable auditable;

  const ColorGroupDetailsDto({
    required this.id,
    required this.colors,
    required this.colorGroup,
    required this.auditable,
  });

  @override
  ColorGroupDetails get toEntity => ColorGroupDetails(
    id: id,
    colors: colors.map((e) => e.toEntity).toList(),
    colorGroup: colorGroup.toEntity,
    auditable: auditable,
  );

  factory ColorGroupDetailsDto.fromJson(Map<String, dynamic> json) {
    return ColorGroupDetailsDto(
      id: json['id'] as String,
      colors: (json['colors'] as List<dynamic>)
          .map((e) => NameRefDto.fromJson(e))
          .toList(),
      colorGroup: NameRefDto.fromJson(json['colorGroup']),
      auditable: Auditable.fromJson(json['auditable']),
    );
  }
}
