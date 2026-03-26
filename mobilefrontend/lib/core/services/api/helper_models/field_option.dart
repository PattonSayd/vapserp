import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';

class NameRefDto extends EntityConverter<NameRef> {
  const NameRefDto({required this.id, required this.name, this.auditable});

  final String id;
  final String name;
  final Auditable? auditable;

  factory NameRefDto.fromEntity(NameRef entity) {
    return NameRefDto(
      id: entity.id,
      name: entity.name,
    );
  }

  factory NameRefDto.fromJson(Map<String, dynamic> json) {
    return NameRefDto(
      id: json['id'] as String,
      name: json['name'] as String,
      auditable: json['auditable'] != null
          ? Auditable.fromJson(json['auditable'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  NameRef get toEntity => NameRef(id: id, name: name, auditable: auditable);
}

class NameRef extends DisplayName {
  final String id;
  final String name;
  final Auditable? auditable;

  const NameRef({
    required this.id,
    required this.name,
    this.auditable,
  });

  @override
  String get displayName => name;

  @override
  String toString() => 'NameRef(id: $id, name: $name, auditable: $auditable)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NameRef &&
        other.id == id &&
        other.name == name &&
        other.auditable == auditable;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ auditable.hashCode;

  NameRef copyWith({
    String? id,
    String? name,
    Auditable? auditable,
  }) {
    return NameRef(
      id: id ?? this.id,
      name: name ?? this.name,
      auditable: auditable ?? this.auditable,
    );
  }
}
