import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/modules/domain/module.dart';

class ModuleDto extends EntityConverter<Module> {
  final String id;
  final int orderNumber;
  final String code;
  final String displayName;
  final String type;
  final Iterable<ModuleDto> submenus;

  const ModuleDto({
    required this.id,
    required this.orderNumber,
    required this.code,
    required this.displayName,
    required this.type,
    required this.submenus,
  });

  @override
  Module get toEntity {
    return Module(
      id: id,
      orderNumber: orderNumber,
      metadata: ModuleMetadata.fromCode(code),
      displayName: displayName,
      type: type,
      submenus: submenus.map((e) => e.toEntity).toList(),
    );
  }

  factory ModuleDto.fromJson(Map<String, dynamic> json) {
    return ModuleDto(
      id: json['id'] as String,
      orderNumber: (json['orderNumber'] as num).toInt(),
      code: json['name'] as String,
      displayName: json['displayName'] as String,
      type: json['type'] as String,
      submenus: (json['submenus'] as List<dynamic>).map(
        (e) => ModuleDto.fromJson(e),
      ),
    );
  }
}
