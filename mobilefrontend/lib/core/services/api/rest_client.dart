import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:vaps_erp/core/error_handling/extension/dio_error_extension.dart';

part 'interceptors/load_time_interceptor.dart';

final bool _isDebug = !kReleaseMode && true;

typedef RestResponse = Response<Map<String, dynamic>>;

final restClientProvider = Provider<RestClient>((ref) {
  return RestClient();
}, name: 'RestClientProvider');

class RestClient {
  late final Dio _dio;

  void init(String baseUrl, {Iterable<Interceptor>? interceptors}) {
    _dio = Dio()
      ..options = BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 25),
      )
      ..interceptors.addAll([
        ...?interceptors,

        /// Logs request and response info
        /// only in debug mode
        if (kDebugMode) LoadTimeInterceptor(),
        if (_isDebug)
          PrettyDioLogger(
            error: true,
            compact: true,
            request: true,
            requestHeader: true,
            responseBody: true,
            responseHeader: true,
            requestBody: true,
          ),
      ]);
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _errorHandler(
      () async {
        return _dio.get(
          path,
          queryParameters: queryParameters,
          //Every request can pass an Options object which will be merged with Dio.options
          options: options,
          cancelToken: cancelToken,
        );
      },
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _errorHandler(
      () async {
        return _dio.post(
          path,
          queryParameters: queryParameters,
          data: data,
          options: options,
          cancelToken: cancelToken,
        );
      },
    );
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _errorHandler(
      () async {
        return _dio.patch(
          path,
          data: data,
          options: options,
          cancelToken: cancelToken,
        );
      },
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _errorHandler(
      () async {
        return _dio.put(
          path,
          data: data,
          options: options,
          cancelToken: cancelToken,
        );
      },
    );
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _errorHandler(
      () async {
        return _dio.delete(
          path,
          data: data,
          options: options,
          cancelToken: cancelToken,
        );
      },
    );
  }

  Future<T> _errorHandler<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e, st) {
      final error = e.handleDioException;
      if (_isDebug) {
        debugPrintStack(stackTrace: st, label: e.toString());
      }
      throw Error.throwWithStackTrace(error, st);
    }
  }
}
