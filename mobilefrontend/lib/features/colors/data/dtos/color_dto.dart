import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/colors/domain/color_entity.dart';

class ColorDto extends EntityConverter<ColorEntity> {
  final String id;
  final String name;
  final String? hexCode;

  const ColorDto({
    required this.id,
    required this.name,
    required this.hexCode,
  });

  factory ColorDto.fromJson(Map<String, dynamic> json) {
    return ColorDto(
      id: json['id'] as String,
      name: json['name'] as String,
      hexCode: json['hexCode'] as String?,
    );
  }

  @override
  ColorEntity get toEntity => ColorEntity(id: id, name: name, hexCode: hexCode);

  @override
  String toString() => 'ColorsDto(id: $id, name: $name, hexCode: $hexCode)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ColorDto &&
        other.id == id &&
        other.name == name &&
        other.hexCode == hexCode;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ hexCode.hashCode;
}
