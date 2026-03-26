import 'package:equatable/equatable.dart';

enum FilterOperators {
  inOperator('IN'),
  notIn('NOT_IN'),
  like('LIKE'),
  equal('EQUAL'),
  or('OR');

  final String value;
  const FilterOperators(this.value);
}

class FiltersRequest with EquatableMixin {
  final String globalOperator;
  final List<FilterColumn<dynamic>>? filters;
  final int? page;
  final int? size;
  final String? sort;

  const FiltersRequest({
    this.globalOperator = 'AND',
    this.filters = const [],
    this.page = 0,
    this.size = 20,
    this.sort = 'name,asc',
  });

  factory FiltersRequest.search({
    int? page,
    List<FilterColumn<dynamic>>? filters,
  }) {
    return FiltersRequest(
      filters: filters,
      page: page,
    );
  }

  factory FiltersRequest.searchOr({
    int? page,
    List<FilterColumn>? filters,
  }) {
    return FiltersRequest(
      filters: filters,
      page: page,
      globalOperator: 'OR',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'globalOperator': globalOperator,
      'filters': filters?.map((e) => e.toJson()).toList(),
      'page': page,
      'size': size,
      'sort': sort,
    };
  }

  @override
  List<Object?> get props => [globalOperator, filters, page, size, sort];
}

class FilterColumn<T> {
  final String column;
  final T value;
  final FilterOperators operator;
  final String? groupId;

  const FilterColumn._({
    required this.column,
    required this.value,
    required this.operator,
    this.groupId,
  });

  static FilterColumn<T>? of<T>({
    required String column,
    required T? value,
    required FilterOperators operator,
    required String? groupId,
  }) {
    if (value == null) return null;

    if (value is String && value.trim().isEmpty) return null;
    if (value is Iterable && value.isEmpty) return null;
    if (value is Map && value.isEmpty) return null;

    return FilterColumn<T>._(
      column: column,
      value: value,
      operator: operator,
      groupId: groupId,
    );
  }

  Map<String, dynamic> toJson() => {
    'column': column,
    'value': value,
    'operator': operator.value,
    if (groupId != null) 'groupId': groupId,
  };

  @override
  String toString() =>
      'FilterRequest(column: $column, value: $value, operator: ${operator.value}), groupId: $groupId';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FilterColumn &&
          other.column == column &&
          other.value == value &&
          other.operator == operator &&
          other.groupId == groupId;

  @override
  int get hashCode =>
      column.hashCode ^ value.hashCode ^ operator.hashCode ^ groupId.hashCode;
}

class F {
  final String column;
  final String? groupId;
  const F._(this.column, {this.groupId});

  static F col(String column, {String? groupId}) =>
      F._(column, groupId: groupId);

  FilterColumn<String>? like(String? v) => FilterColumn.of<String>(
    column: column,
    value: v,
    operator: FilterOperators.like,
    groupId: groupId,
  );

  FilterColumn<T>? eq<T>(T? v) => FilterColumn.of<T>(
    column: column,
    value: v,
    operator: FilterOperators.equal,
    groupId: groupId,
  );

  FilterColumn<T>? inOp<T>(T? v) => FilterColumn.of<T>(
    column: column,
    value: v,
    operator: FilterOperators.inOperator,
    groupId: groupId,
  );

  FilterColumn<T>? notIn<T>(T? v) => FilterColumn.of<T>(
    column: column,
    value: v,
    operator: FilterOperators.notIn,
    groupId: groupId,
  );
}
