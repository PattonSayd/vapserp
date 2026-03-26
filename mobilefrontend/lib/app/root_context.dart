import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/app.dart';
import 'package:vaps_erp/app/initialization/composition/composition_result.dart';
import 'package:vaps_erp/app/app_scope.dart';

class RootContext extends StatelessWidget {
  const RootContext({required this.compositionResult, super.key});

  final CompositionResult compositionResult;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      scope: compositionResult.scope,
      child: const WindowSizeScope(child: App()),
    );
  }
}
