import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vaps_erp/core/error_handling/internal_exception_type.dart';
import 'package:vaps_erp/core/error_handling/domain_exception_type.dart';
import 'package:vaps_erp/core/error_handling/server_exception_type.dart';

part 'app_exception.freezed.dart';

@freezed
abstract class AppException with _$AppException implements Exception {
  const factory AppException.serverException({
    required ServerExceptionType type,
    required String? message,
    int? code,
  }) = ServerException;

  const factory AppException.domainException({
    required DomainExceptionType type,
    required String? message,
    int? code,
  }) = DomainException;

  const factory AppException.internalException({
    required InternalExceptionType type,
    String? message,
  }) = InternalException;

  const factory AppException.suppressException({
    required String message,
    dynamic error,
  }) = SuppressException;
}

class CancelException implements Exception {
  const CancelException();
}
