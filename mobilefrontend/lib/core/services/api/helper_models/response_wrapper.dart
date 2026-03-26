import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

class ResponseWrapper<T> {
  final bool success;
  final T? data;
  final ErrorPayload? error;
  final String? message;

  const ResponseWrapper({
    required this.success,
    this.data,
    this.error,
    this.message,
  });

  factory ResponseWrapper.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) {
    return ResponseWrapper<T>(
      success: json['success'] as bool,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      error: json['error'] != null && json['error'] is Map<String, dynamic>
          ? ErrorPayload.fromJson(json['error'] as Map<String, dynamic>)
          : null,
      message: json['message'] as String?,
    );
  }

  @override
  String toString() {
    return 'ResponseWrapper(success: $success, data: $data, error: $error, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ResponseWrapper<T> &&
        other.success == success &&
        other.data == data &&
        other.error == error &&
        other.message == message;
  }

  @override
  int get hashCode {
    return success.hashCode ^ data.hashCode ^ error.hashCode ^ message.hashCode;
  }
}

class ErrorPayload {
  final String? type;
  final String? title;
  final int? code;
  final List<String>? detail;
  final String? instance;
  final DateTime? timestamp;

  const ErrorPayload({
    this.type,
    this.title,
    this.code,
    this.detail,
    this.instance,
    this.timestamp,
  });

  factory ErrorPayload.fromJson(Map<String, dynamic> json) {
    return ErrorPayload(
      type: json['type'] as String?,
      title: json['title'] as String?,
      code: json['code'] != null ? int.tryParse(json['code'].toString()) : null,
      detail: (json['detail'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      instance: json['instance'] as String?,
      timestamp: json['timestamp'] != null
          ? DateTime.tryParse(json['timestamp'])
          : null,
    );
  }

  @override
  String toString() {
    return 'ErrorPayload(type: $type, title: $title, code: $code, detail: $detail, instance: $instance, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ErrorPayload &&
        other.type == type &&
        other.title == title &&
        other.code == code &&
        listEquals(other.detail, detail) &&
        other.instance == instance &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode {
    return type.hashCode ^
        title.hashCode ^
        code.hashCode ^
        detail.hashCode ^
        instance.hashCode ^
        timestamp.hashCode;
  }
}

class DataPayload<T> {
  final List<T> content;
  final Pagination? pagination;

  const DataPayload({
    required this.content,
    this.pagination,
  });

  factory DataPayload.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) {
    final dynamic contentJson = json['content'];
    final List<T> parsedContent = contentJson is List
        ? contentJson.map(fromJsonT).toList()
        : [fromJsonT(contentJson)];

    return DataPayload(
      content: parsedContent,
      pagination: json['page'] != null
          ? Pagination.fromJson(json['page'])
          : null,
    );
  }

  Map<String, dynamic> toJson(Object Function(T) toJsonT) {
    return {
      'content': content.map(toJsonT).toList(),
      'page': pagination?.toJson(),
    };
  }

  @override
  String toString() =>
      'DataPayload(content: $content, pagination: $pagination)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DataPayload<T> &&
        listEquals(other.content, content) &&
        other.pagination == pagination;
  }

  @override
  int get hashCode => content.hashCode ^ pagination.hashCode;
}

class Pagination {
  final int size;
  final int number;
  final int totalElements;
  final int totalPages;

  const Pagination({
    required this.size,
    required this.number,
    required this.totalElements,
    required this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      size: json['size'] as int,
      number: json['number'] as int,
      totalElements: json['totalElements'] as int,
      totalPages: json['totalPages'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'size': size,
      'number': number,
      'totalElements': totalElements,
      'totalPages': totalPages,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Pagination &&
        other.size == size &&
        other.number == number &&
        other.totalElements == totalElements &&
        other.totalPages == totalPages;
  }

  @override
  int get hashCode {
    return size.hashCode ^
        number.hashCode ^
        totalElements.hashCode ^
        totalPages.hashCode;
  }

  @override
  String toString() {
    return 'Pagination(size: $size, number: $number, totalElements: $totalElements, totalPages: $totalPages)';
  }
}

class Auditable with EquatableMixin {
  final bool deleted;
  final String createdById;
  final String createdByName;

  const Auditable({
    required this.deleted,
    required this.createdById,
    required this.createdByName,
  });

  factory Auditable.fromJson(Map<String, dynamic> json) {
    return Auditable(
      deleted: json['deleted'] as bool,
      createdById: json['createdById'] as String,
      createdByName: json['createdByName'] as String,
    );
  }

  @override
  List<Object?> get props => [deleted, createdById, createdByName];

  Auditable copyWith({
    bool? deleted,
    String? createdById,
    String? createdByName,
  }) {
    return Auditable(
      deleted: deleted ?? this.deleted,
      createdById: createdById ?? this.createdById,
      createdByName: createdByName ?? this.createdByName,
    );
  }
}
