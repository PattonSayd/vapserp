import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';
import 'package:vaps_erp/features/shared/controllers/enum_editing_controller.dart';

class StoreBranch extends DisplayName {
  final String id;
  final String code;
  final String name;
  final String? tin;
  final NameRefDto? representative;
  final NameRefDto? region;
  final NameRefDto? customer;
  final Auditable auditable;

  @override
  String get displayName => name;

  const StoreBranch({
    required this.id,
    required this.code,
    required this.name,
    this.tin,
    this.representative,
    this.region,
    this.customer,
    required this.auditable,
  });
}
