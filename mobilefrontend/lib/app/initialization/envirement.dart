import 'package:flutter/foundation.dart';

enum Environment {
  /// Development environment.
  dev._('DEV'),

  /// Staging environment.
  staging._('STAGING'),

  /// Production environment.
  prod._('PROD');

  /// The environment value.
  final String value;

  const Environment._(this.value);

  static Environment from(String? value) {
    return Environment.values.firstWhere(
      (element) => element.value == value,
      orElse: () => kReleaseMode ? Environment.prod : Environment.dev,
    );
  }
}

extension EnvironmentExt on Environment {
  bool get isDev => this == Environment.dev;
  bool get isStaging => this == Environment.staging;
  bool get isProd => this == Environment.prod;

  T map<T>({
    required T Function() dev,
    required T Function() staging,
    required T Function() prod,
  }) => switch (this) {
    Environment.dev => dev(),
    Environment.staging => staging(),
    Environment.prod => prod(),
  };

  T maybeMap<T>({
    required T Function() orElse,
    T Function()? dev,
    T Function()? staging,
    T Function()? prod,
  }) => map(
    dev: dev ?? orElse,
    staging: staging ?? orElse,
    prod: prod ?? orElse,
  );
}
