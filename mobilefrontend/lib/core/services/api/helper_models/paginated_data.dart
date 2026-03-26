import 'package:equatable/equatable.dart';

import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/response_wrapper.dart';

typedef AsyncPaginated<T extends EntityConverter<dynamic>> =
    Future<PaginatedDataDto<T>>;

// Объект передачи данных с сервера
class PaginatedDataDto<T extends EntityConverter<dynamic>> {
  final List<T> content;
  final Pagination pagination;

  const PaginatedDataDto({
    required this.content,
    required this.pagination,
  });

  factory PaginatedDataDto.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginatedDataDto<T>(
      content: (json['content'] as List<dynamic>)
          .map((e) => fromJsonT(e as Map<String, dynamic>))
          .toList(),
      pagination: Pagination.fromJson(json['page'] as Map<String, dynamic>),
    );
  }
  @override
  String toString() =>
      'PaginatedDataDto<$T>(content: $content, pagination: $pagination)';
}

extension PaginatedDataDtoX<T extends EntityConverter<E>, E>
    on PaginatedDataDto<T> {
  PaginatedData<E> get toEntity => PaginatedData<E>(
    content: content.map((e) => e.toEntity).toList(),
    pagination: pagination,
  );
}

class PaginatedData<T> with EquatableMixin {
  final List<T> content;
  final Pagination pagination;
  final bool isLoadingMore;

  const PaginatedData({
    required this.content,
    required this.pagination,
    this.isLoadingMore = false,
  });

  int get page => pagination.number;
  bool get loadLocked => isLoadingMore || page + 1 >= pagination.totalPages;

  PaginatedData<T> copyWith({
    List<T>? content,
    Pagination? pagination,
    bool? isLoadingMore,
  }) {
    return PaginatedData<T>(
      content: content ?? this.content,
      pagination: pagination ?? this.pagination,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [content, pagination, isLoadingMore];
}
