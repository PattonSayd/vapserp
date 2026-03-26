import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/initialization/app_config.dart';
import 'package:vaps_erp/core/utils/error_reporter/error_reporter.dart';
import 'package:vaps_erp/core/utils/logger/logger.dart';
import 'package:vaps_erp/core/utils/logger/printing_log_observer.dart';
import 'package:vaps_erp/app/initialization/composition/composition_root.dart';
import 'package:vaps_erp/app/initialization/fallback/initialization_failed_app.dart';
import 'package:vaps_erp/app/root_context.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  const config = ApplicationConfig();
  final errorReporter = await createErrorReporter(config);

  final logger = createReportingLogger(
    observers: [
      ErrorReporterLogObserver(errorReporter),
      if (!kReleaseMode) const PrintingLogObserver(logLevel: LogLevel.trace),
    ],
  );

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    logger.logFlutterError(details);
  };

  WidgetsBinding.instance.platformDispatcher.onError =
      logger.logPlatformDispatcherError;

  Future<void> composeAndRun() async {
    try {
      final compositionResult = await composeDependencies(
        config: config,
        logger: logger,
      );

      FlutterNativeSplash.remove();

      runApp(
        UncontrolledProviderScope(
          container: compositionResult.container,
          child: RootContext(
            compositionResult: compositionResult,
          ),
        ),
      );
    } catch (e, stackTrace) {
      logger.error(
        'Initialization failed',
        error: e,
        stackTrace: stackTrace,
      );
      runApp(
        InitializationFailedApp(
          error: e,
          stackTrace: stackTrace,
          onRetryInitialization: composeAndRun,
        ),
      );
    }
  }

  await composeAndRun();
}
