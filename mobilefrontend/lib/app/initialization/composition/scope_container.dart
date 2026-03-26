import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:vaps_erp/app/initialization/app_config.dart';
import 'package:vaps_erp/core/utils/logger/logger.dart';

@immutable
class ScopeContainer {
  const ScopeContainer({
    required this.logger,
    required this.config,
    required this.packageInfo,
  });

  final Logger logger;
  final ApplicationConfig config;
  final PackageInfo packageInfo;
}
