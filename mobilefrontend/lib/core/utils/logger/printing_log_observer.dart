import 'dart:developer' as dev;

import 'package:clock/clock.dart';
import 'package:stack_trace/stack_trace.dart';
import 'package:vaps_erp/core/utils/logger/logger.dart';

final class PrintingLogObserver with LogObserver {
  const PrintingLogObserver({required this.logLevel});

  final LogLevel logLevel;

  @override
  void onLog(LogMessage logMessage) {
    if (logMessage.level.index >= logLevel.index) {
      StackTrace? stack;

      if (logMessage.stackTrace case final stackTrace?) {
        stack = Trace.from(stackTrace).terse;
      }

      final prefix = '${logMessage.level.toShortName()} ';
      final formatted = logMessage.color.colorize(
        '$prefix${logMessage.message}',
      );

      dev.log(
        formatted,
        name: logMessage.tag ?? '',
        level: logMessage.level.index,
        error: logMessage.error,
        stackTrace: stack,
        time: clock.now(),
      );
    }
  }
}
