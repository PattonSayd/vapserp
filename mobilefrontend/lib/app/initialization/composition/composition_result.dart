import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/app/initialization/composition/scope_container.dart';

@immutable
final class CompositionResult {
  const CompositionResult({
    required this.scope,
    required this.millisecondsSpent,
    required this.container,
  });

  final ScopeContainer scope;
  final ProviderContainer container;
  final int millisecondsSpent;

  @override
  String toString() =>
      'CompositionResult('
      'scope: $scope, '
      'millisecondsSpent: $millisecondsSpent,'
      'container: ${container.runtimeType}'
      ')';
}
