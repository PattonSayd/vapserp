import 'package:vaps_erp/app/initialization/envirement.dart';

class ApplicationConfig {
  const ApplicationConfig();

  // The application name.
  final appTitle = 'VAPS ERP';

  // The current environment.
  Environment get environment {
    final String env = const String.fromEnvironment('ENVIRONMENT').trim();

    return Environment.from(env);
  }

  /// The Sentry DSN for error reporting.
  String get sentryDsn => const String.fromEnvironment('SENTRY_DSN').trim();

  bool get enableSentry => sentryDsn.isNotEmpty;

  // The base URL for the API.
  String get apiBaseUrl => const String.fromEnvironment('API_BASE_URL').trim();
}
