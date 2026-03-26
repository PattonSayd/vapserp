import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/initialization/composition/scope_container.dart';

class AppScope extends StatelessWidget {
  const AppScope({
    required this.scope,
    required this.child,
    super.key,
  });

  final ScopeContainer scope;
  final Widget child;

  static ScopeContainer of(BuildContext context) =>
      context.inhOf<_ScopeInherited>(listen: false).scope;

  @override
  Widget build(BuildContext context) {
    return _ScopeInherited(scope: scope, child: child);
  }
}

/// A scope that provides composed [ScopeContainer].
class _ScopeInherited extends InheritedWidget {
  const _ScopeInherited({
    required super.child,
    required this.scope,
  });

  final ScopeContainer scope;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<ScopeContainer>('scope', scope),
    );
  }

  @override
  bool updateShouldNotify(_ScopeInherited oldWidget) {
    return !identical(scope, oldWidget.scope);
  }
}
