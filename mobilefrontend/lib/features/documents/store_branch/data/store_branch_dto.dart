import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/documents/store_branch/domain/store_branch.dart';

class StoreBranchDto extends EntityConverter<StoreBranch> {
  final String id;
  final String code;
  final String name;
  final String? tin;
  final NameRefDto? representative;
  final NameRefDto? region;
  final NameRefDto? customer;
  final Auditable auditable;

  const StoreBranchDto({
    required this.id,
    required this.code,
    required this.name,
    this.tin,
    this.representative,
    this.region,
    this.customer,
    required this.auditable,
  });

  factory StoreBranchDto.fromJson(Map<String, dynamic> json) => StoreBranchDto(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    tin: json['tin'] as String?,
    representative: NameRefDto.fromJson(json['representative']),
    region: NameRefDto.fromJson(json['region']),
    customer: NameRefDto.fromJson(json['customer']),
    auditable: Auditable.fromJson(json['auditable']),
  );

  @override
  StoreBranch get toEntity => StoreBranch(
    id: id,
    code: code,
    name: name,
    tin: tin,
    representative: representative,
    region: region,
    customer: customer,
    auditable: auditable,
  );
}
