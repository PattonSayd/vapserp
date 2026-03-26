import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/sizes/domain/size_group_details.dart';

class SizeGroupDetailsDto extends EntityConverter<SizeGroupDetails> {
  final String id;
  final NameRefDto size;
  final NameRefDto group;
  final List<NameRefDto>? sizes;
  final Auditable auditable;

  const SizeGroupDetailsDto({
    required this.id,
    required this.size,
    required this.group,
    this.sizes,
    required this.auditable,
  });

  factory SizeGroupDetailsDto.fromJson(Map<String, dynamic> json) {
    return SizeGroupDetailsDto(
      id: json['id'] as String,
      size: NameRefDto.fromJson(json['size'] as Map<String, dynamic>),
      group: NameRefDto.fromJson(json['group'] as Map<String, dynamic>),
      sizes: (json['sizes'] as List<dynamic>?)
          ?.map((e) => NameRefDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      auditable: Auditable.fromJson(json['auditable'] as Map<String, dynamic>),
    );
  }

  @override
  SizeGroupDetails get toEntity => SizeGroupDetails(
    id: id,
    size: size.toEntity,
    group: group.toEntity,
    sizes: sizes?.map((e) => e.toEntity).toList(),
    auditable: auditable,
  );
}
