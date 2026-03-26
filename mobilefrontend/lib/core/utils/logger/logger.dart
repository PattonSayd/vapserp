import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:vaps_erp/core/utils/logger/printing_log_observer.dart';

base class Logger {
  Logger({List<LogObserver>? observers, this.tag}) {
    _observers.addAll(observers ?? []);
  }

  final _observers = <LogObserver>{};
  final String? tag;

  @mustCallSuper
  void log(LogMessage logMessage) {
    if (destroyed) return;

    notifyObservers(logMessage);
  }

  void trace(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) => _log(
    message: message,
    level: LogLevel.trace,
    color: LogColor.blue,
    tag: tag,
    error: error,
    stackTrace: stackTrace,
  );

  void debug(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) => _log(
    message: message,
    level: LogLevel.debug,
    color: LogColor.cyan,
    tag: tag,
    error: error,
    stackTrace: stackTrace,
  );

  void info(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) => _log(
    message: message,
    level: LogLevel.info,
    color: LogColor.green,
    tag: tag,
    error: error,
    stackTrace: stackTrace,
  );

  void warn(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) => _log(
    message: message,
    level: LogLevel.warn,
    color: LogColor.brown,
    tag: tag,
    error: error,
    stackTrace: stackTrace,
  );

  void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) => _log(
    message: message,
    level: LogLevel.error,
    color: LogColor.red,
    tag: tag,
    error: error,
    stackTrace: stackTrace,
  );

  void fatal(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) => _log(
    message: message,
    level: LogLevel.fatal,
    color: LogColor.purple,
    tag: tag,
    error: error,
    stackTrace: stackTrace,
  );

  void _log({
    required String message,
    required LogLevel level,
    required LogColor color,
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) => log(
    LogMessage(
      message: message,
      level: level,
      color: color,
      tag: this.tag ?? tag,
      error: error,
      stackTrace: stackTrace,
      timestamp: clock.now(),
    ),
  );

  void logZoneError(Object error, StackTrace stackTrace) {
    this.error('Zone error', error: error, stackTrace: stackTrace);
  }

  void logFlutterError(FlutterErrorDetails details) {
    error('Flutter Error', error: details.exception);
  }

  bool logPlatformDispatcherError(Object error, StackTrace stackTrace) {
    this.error(
      'PlatformDispatcher Error',
      error: error,
      stackTrace: stackTrace,
    );

    return true;
  }

  void addObserver(LogObserver observer) {
    _observers.add(observer);
  }

  void removeObserver(LogObserver observer) {
    _observers.remove(observer);
  }

  void notifyObservers(LogMessage logMessage) {
    for (final observer in _observers) {
      observer.onLog(logMessage);
    }
  }

  bool get destroyed => _destroyed;
  var _destroyed = false;

  @mustCallSuper
  Future<void> destroy() async {
    if (_destroyed) return;

    _destroyed = true;
    _observers.clear();
  }
}

enum LogLevel implements Comparable<LogLevel> {
  trace._(),
  debug._(),
  info._(),
  warn._(),
  error._(),
  fatal._(),
  off._();

  const LogLevel._();

  @override
  int compareTo(LogLevel other) => index - other.index;

  String toShortName() => switch (this) {
    LogLevel.trace => '🔎 [TRC]',
    LogLevel.debug => '🪲 [DBG]',
    LogLevel.info => '💡 [INF]',
    LogLevel.warn => '⚠️ [WRN]',
    LogLevel.error => '⛔ [ERR]',
    LogLevel.fatal => '👾 [FTL]',
    LogLevel.off => '',
  };
}

mixin LogObserver {
  void onLog(LogMessage logMessage);
}

class LogMessage {
  const LogMessage({
    required this.message,
    required this.level,
    required this.timestamp,
    required this.color,
    this.tag,
    this.error,
    this.stackTrace,
  });

  final String message;
  final LogLevel level;
  final String? tag;
  final DateTime timestamp;
  final LogColor color;

  final Object? error;
  final StackTrace? stackTrace;
}

enum LogColor {
  black('\x1B[30m'),
  white('\x1B[37m'),
  red('\x1B[31m'),
  green('\x1B[32m'),
  brown('\x1B[38;5;94m'),
  blue('\x1B[34m'),
  cyan('\x1B[36m'),
  purple('\x1B[35m');

  const LogColor(this._code);
  final String _code;

  static const _resetCode = '\x1B[0m';

  String colorize(String msg) {
    final pattern = RegExp(r'(^.*$)', multiLine: true);
    return msg.replaceAllMapped(
      pattern,
      (match) => '$_code${match.group(0)}$_resetCode',
    );
  }
}

Logger devlog({LogLevel level = LogLevel.trace, String? tag}) {
  return Logger(
    tag: tag,
    observers: [PrintingLogObserver(logLevel: level)],
  );
}
