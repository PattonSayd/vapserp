import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:vaps_erp/app/initialization/app_config.dart';
import 'package:vaps_erp/core/extensions/future_extension.dart';
import 'package:vaps_erp/core/services/api/interceptors/token_interceptor.dart';
import 'package:vaps_erp/core/services/api/rest_client.dart';
import 'package:vaps_erp/core/services/persistence/key_value_db_prefs.dart';
import 'package:vaps_erp/core/utils/error_reporter/error_reporter.dart';
import 'package:vaps_erp/core/utils/error_reporter/sentry_error_reporter.dart';
import 'package:vaps_erp/core/utils/logger/logger.dart';
import 'package:vaps_erp/app/initialization/composition/composition_result.dart';
import 'package:vaps_erp/app/initialization/composition/scope_container.dart';
import 'package:vaps_erp/core/utils/logger/provider_log_observer.dart';
import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';

Future<ErrorReporter> createErrorReporter(ApplicationConfig config) async {
  final errorReporter = SentryErrorReporter(
    sentryDsn: config.sentryDsn,
    environment: config.environment.value,
  );

  if (config.enableSentry) {
    await errorReporter.initialize();
  }

  return errorReporter;
}

Logger createReportingLogger({List<LogObserver> observers = const []}) {
  final Logger logger = Logger();

  for (final observer in observers) {
    logger.addObserver(observer);
  }

  return logger;
}

Future<CompositionResult> composeDependencies({
  required ApplicationConfig config,
  required Logger logger,
}) async {
  final Stopwatch stopwatch = clock.stopwatch()..start();

  logger.debug('Initializing dependencies...');

  final ScopeContainer scope = await _initializeAppScope(config, logger);

  final ProviderContainer container = await _initializeProviderContainer(
    scope,
  );

  stopwatch.stop();
  logger.debug(
    'Dependencies initialized successfully in ${stopwatch.elapsedMilliseconds} ms.',
  );

  return CompositionResult(
    scope: scope,
    millisecondsSpent: stopwatch.elapsedMilliseconds,
    container: container,
  );
}

/// Initializes the application scope.
Future<ScopeContainer> _initializeAppScope(
  ApplicationConfig config,
  Logger logger,
) async {
  final packageInfo = await PackageInfo.fromPlatform();

  return ScopeContainer(
    logger: logger,
    config: config,
    packageInfo: packageInfo,
  );
}

// Warming up the provider container to ensure that all providers are initialized
Future<ProviderContainer> _initializeProviderContainer(
  ScopeContainer scope,
) async {
  final container = ProviderContainer(
    observers: [
      if (!kReleaseMode) const ProviderLogObserver(),
    ],
    retry: (retryCount, error) {
      return null;
    },
  );

  // Initialize key-value shared preferences
  await container.read(keyValueDbProvider).init();

  // Check authentication state from secured storage
  await container.read(currentUserStateProvider.future).suppressError();

  final interceptors = [
    // Token interceptor to add auth tokens to requests
    TokenInterceptor(container),
  ];

  // Initialize REST client with the API base URL
  container
      .read(restClientProvider)
      .init(scope.config.apiBaseUrl, interceptors: interceptors);

  return container;
}
