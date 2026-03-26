import 'dart:io';

import 'package:dio/dio.dart';
import 'package:vaps_erp/core/error_handling/app_exception.dart';
import 'package:vaps_erp/core/error_handling/server_exception_type.dart';

extension DioErrorExtension on Object {
  AppException get handleDioException {
    final error = this;

    if (error is DioException) {
      return error.dioToResponseException();
    }

    return ServerException(
      type: ServerExceptionType.unknown,
      message: error.toString(),
    );
  }
}

extension _DioExceptionExtension on DioException {
  AppException dioToResponseException() {
    final statusCode = response?.statusCode;
    final message = response?.statusMessage ?? '';

    return switch (type) {
      DioExceptionType.badResponse => switch (statusCode) {
        HttpStatus.badRequest => ServerException(
          type: ServerExceptionType.badRequest,
          message: message,
          code: statusCode,
        ),
        HttpStatus.unauthorized => ServerException(
          type: ServerExceptionType.unauthorized,
          message: message,
          code: statusCode,
        ),
        HttpStatus.forbidden => ServerException(
          type: ServerExceptionType.forbidden,
          message: message,
          code: statusCode,
        ),
        HttpStatus.notFound ||
        HttpStatus.methodNotAllowed ||
        HttpStatus.notImplemented => ServerException(
          type: ServerExceptionType.notFound,
          message: message,
          code: statusCode,
        ),
        HttpStatus.conflict => ServerException(
          type: ServerExceptionType.conflict,
          message: message,
          code: statusCode,
        ),
        HttpStatus.internalServerError ||
        HttpStatus.badGateway => ServerException(
          type: ServerExceptionType.internal,
          message: message,
          code: statusCode,
        ),
        HttpStatus.serviceUnavailable => ServerException(
          type: ServerExceptionType.serviceUnavailable,
          message: message,
          code: statusCode,
        ),
        _ => ServerException(
          type: ServerExceptionType.unknown,
          message: message,
          code: statusCode,
        ),
      },
      DioExceptionType.connectionError => ServerException(
        type: ServerExceptionType.noNetwork,
        message: message,
        code: statusCode,
      ),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout => ServerException(
        type: ServerExceptionType.timeOut,
        message: message,
        code: statusCode,
      ),
      DioExceptionType.badCertificate => ServerException(
        type: ServerExceptionType.unknown,
        message: message,
        code: statusCode,
      ),
      DioExceptionType.unknown => ServerException(
        type: ServerExceptionType.unknown,
        message: message,
        code: statusCode,
      ),
      DioExceptionType.cancel => SuppressException(
        message: 'Cancel Token',
        error: message,
      ),
    };
  }
}
