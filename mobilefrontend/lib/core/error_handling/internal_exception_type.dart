import 'package:vaps_erp/core/error_handling/app_exception.dart';

enum InternalExceptionType {
  unknown,
  general,
  accessDefied,
  typeMismatch,
  cacheNotFound,
}

extension InternalErrorExtension on Object {
  AppException get handleInternalException {
    final error = this;

    return switch (error) {
      TypeError _ => const InternalException(
        type: InternalExceptionType.typeMismatch,
        message: 'Unacceptable argument',
      ),
      InternalException(:final type)
          when type == InternalExceptionType.general =>
        error,

      SuppressException _ => error,

      InternalException(:final type)
          when type == InternalExceptionType.cacheNotFound =>
        InternalException(
          type: InternalExceptionType.cacheNotFound,
          message: error.toString(),
        ),

      _ => InternalException(
        type: InternalExceptionType.unknown,
        message: error.toString(),
      ),
    };
  }
}
