import 'package:equatable/equatable.dart';

import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class ShelfDto extends Equatable implements EntityConverter<Shelf> {
  final String id;
  final String name;
  final String? description;
  final Auditable auditable;

  const ShelfDto({
    required this.id,
    required this.name,
    this.description,
    required this.auditable,
  });

  factory ShelfDto.fromJson(Map<String, dynamic> json) {
    return ShelfDto(
      id: json['shelfId'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      if (description case final desc?) 'Description': desc,
    };
  }

  @override
  Shelf get toEntity => Shelf(
    id: id,
    name: name,
    description: description,
    auditable: auditable,
  );

  @override
  List<Object?> get props => [id, name, description];
}

class Shelf with EquatableMixin {
  final String id;
  final String name;
  final String? description;
  final Auditable auditable;

  const Shelf({
    required this.id,
    required this.name,
    this.description,
    required this.auditable,
  });

  @override
  List<Object?> get props => [id, name, description, auditable];

  Shelf copyWith({
    String? id,
    String? name,
    String? description,
    Auditable? auditable,
  }) {
    return Shelf(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      auditable: auditable ?? this.auditable,
    );
  }
}

class ShelfRequest {
  final String? id;
  final String name;
  final String? description;

  const ShelfRequest({
    this.id,
    required this.name,
    this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      if (description case final desc?) 'description': desc,
    };
  }
}
