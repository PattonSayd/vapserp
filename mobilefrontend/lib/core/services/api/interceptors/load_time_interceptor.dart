part of '../rest_client.dart';

final _debug = !kReleaseMode && true;

class LoadTimeInterceptor extends Interceptor {
  static const int kInitialTab = 1;
  static const bool compact = true;
  static const int maxWidth = 90;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra['startTime'] = DateTime.now();
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final startTime = err.requestOptions.extra['startTime'] as DateTime;
    final endTime = DateTime.now();
    final loadTime = endTime.difference(startTime);

    if (_debug) {
      debugPrint(
        '${err.response?.statusCode} ${err.response?.statusMessage} | ${loadTime.inMilliseconds}ms\nReceived error: ${err.requestOptions.baseUrl}${err.requestOptions.path}\nQuery params: ${err.requestOptions.queryParameters}\n${err.message}',
      );
    }

    return handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final startTime = response.requestOptions.extra['startTime'] as DateTime;
    final endTime = DateTime.now();
    final loadTime = endTime.difference(startTime);
    loadTime.inMilliseconds;
    if (_debug) {
      debugPrint(
        '''===============Load Time===================
Status code: ${response.statusCode} | ${loadTime.inMilliseconds}ms\nMaking request: ${response.requestOptions.baseUrl}${response.requestOptions.path}\nQuery params: ${response.requestOptions.queryParameters},
========================================''',
      );
    }

    super.onResponse(response, handler);
  }
}
