// {
//       "stockMainGroup": {
//         "id": "3888f248-bf3d-4014-a319-e5881b90f4b9",
//         "name": "AMARTISMANLAR"
//       },
//       "id": "2850d97a-df69-4ab5-ac54-a93854630d5e",
//       "name": "A4",
//       "auditable": {
//         "deleted": false,
//         "createdById": "07180f37-af90-4403-a2bd-5dd410db3b3e",
//         "createdByName": "admin"
//       }
//     },

import 'package:equatable/equatable.dart';

import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class SubgroupCardsDto extends EntityConverter<SubgroupCards> {
  final NameRefDto stockMainGroup;
  final String id;
  final String name;

  const SubgroupCardsDto({
    required this.stockMainGroup,
    required this.id,
    required this.name,
  });

  factory SubgroupCardsDto.fromEntity(SubgroupCards entity) {
    return SubgroupCardsDto(
      stockMainGroup: NameRefDto.fromEntity(entity.stockMainGroup),
      id: entity.id,
      name: entity.name,
    );
  }

  @override
  SubgroupCards get toEntity {
    return SubgroupCards(
      stockMainGroup: stockMainGroup.toEntity,
      id: id,
      name: name,
    );
  }

  factory SubgroupCardsDto.fromJson(Map<String, dynamic> json) {
    return SubgroupCardsDto(
      stockMainGroup: NameRefDto.fromJson(
        json['stockMainGroup'] as Map<String, dynamic>,
      ),
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mainGroupId': stockMainGroup.id,
      'name': name,
    };
  }
}

class SubgroupCards with EquatableMixin {
  final NameRef stockMainGroup;
  final String id;
  final String name;

  const SubgroupCards({
    required this.stockMainGroup,
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [stockMainGroup, id, name];

  SubgroupCards copyWith({
    NameRef? stockMainGroup,
    String? id,
    String? name,
  }) {
    return SubgroupCards(
      stockMainGroup: stockMainGroup ?? this.stockMainGroup,
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}
