import 'package:flutter/foundation.dart';

import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

class SizeGroupDetails {
  final String id;
  final NameRef size;
  final NameRef group;
  final List<NameRef>? sizes;
  final Auditable auditable;

  const SizeGroupDetails({
    required this.id,
    required this.size,
    required this.group,
    this.sizes,
    required this.auditable,
  });

  @override
  String toString() {
    return 'SizeGroupDetails(id: $id, size: $size, group: $group, sizes: $sizes, auditable: $auditable)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SizeGroupDetails &&
        other.id == id &&
        other.size == size &&
        other.group == group &&
        listEquals(other.sizes, sizes) &&
        other.auditable == auditable;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        size.hashCode ^
        group.hashCode ^
        sizes.hashCode ^
        auditable.hashCode;
  }
}
