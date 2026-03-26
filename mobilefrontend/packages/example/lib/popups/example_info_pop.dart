// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:ui';

import 'package:flutter/material.dart';

/// Flutter code sample for [PopupRoute].

void main() => runApp(const PopupRouteApp());

class PopupRouteApp extends StatelessWidget {
  const PopupRouteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: PopupRouteExample());
  }
}

class PopupRouteExample extends StatelessWidget {
  const PopupRouteExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Placeholder(),
          ElevatedButton(onPressed: () {}, child: Text('dasdsadsadsadsa')),
          FlutterLogo(size: 200),
          Center(
            child: OutlinedButton(
              onPressed: () {
                // This shows a dismissible dialog.
                Navigator.of(context).push(DismissibleDialog<void>());
              },
              child: const Text('Open DismissibleDialog'),
            ),
          ),
        ],
      ),
    );
  }
}

class DismissibleDialog<T> extends PopupRoute<T> {
  @override
  Color? get barrierColor => Colors.black.withValues(alpha: 0.3);

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'Dismissible Dialog';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 200);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: DefaultTextStyle(
          style: Theme.of(context).textTheme.bodyMedium!,
          child: UnconstrainedBox(
            child: _buildDialogContent(context),
          ),
        ),
      ),
    );
  }

  /// ⬇️ Вот тут и происходит красивая анимация (Scale + Fade + Curve)
  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutBack,
    );

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.9, end: 1.0).animate(curved),
          child: child,
        ),
      ),
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            blurRadius: 20,
            color: Colors.black12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            'Dismissible Dialog',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 20),
          const Text('Tap in the scrim or press escape key to dismiss.'),
        ],
      ),
    );
  }
}



// import 'package:flutter/material.dart';

// Future<T?> showBlurredDialog<T>({
//   required BuildContext context,
//   required WidgetBuilder builder,
//   bool barrierDismissible = true,
//   Color? barrierColor,
//   String? barrierLabel,
//   bool useSafeArea = true,
//   bool useRootNavigator = true,
//   RouteSettings? routeSettings,
//   Offset? anchorPoint,
//   TraversalEdgeBehavior? traversalEdgeBehavior,
//   bool fullscreenDialog = false,
//   bool? requestFocus,
//   AnimationStyle? animationStyle,
// }) {
//   assert(_debugIsActive(context));
//   assert(debugCheckHasMaterialLocalizations(context));

//   final CapturedThemes themes = InheritedTheme.capture(
//     from: context,
//     to: Navigator.of(context, rootNavigator: useRootNavigator).context,
//   );

//   return Navigator.of(context, rootNavigator: useRootNavigator).push<T>(
//     _BlurredDialog<T>(
//       context: context,
//       builder: builder,
//       barrierColor:
//           barrierColor ??
//           DialogTheme.of(context).barrierColor ??
//           Theme.of(context).dialogTheme.barrierColor ??
//           Colors.black54,
//       barrierDismissible: barrierDismissible,
//       barrierLabel: barrierLabel,
//       useSafeArea: useSafeArea,
//       settings: routeSettings,
//       themes: themes,
//       anchorPoint: anchorPoint,
//       traversalEdgeBehavior:
//           traversalEdgeBehavior ?? TraversalEdgeBehavior.closedLoop,
//       requestFocus: requestFocus,
//       fullscreenDialog: fullscreenDialog,
//     ),
//   );
// }

// bool _debugIsActive(BuildContext context) {
//   if (context is Element && !context.debugIsActive) {
//     throw FlutterError.fromParts(<DiagnosticsNode>[
//       ErrorSummary('This BuildContext is no longer valid.'),
//       ErrorDescription(
//         'The showDialog function context parameter is a BuildContext that is no longer valid.',
//       ),
//       ErrorHint(
//         'This can commonly occur when the showDialog function is called after awaiting a Future. '
//         'In this situation the BuildContext might refer to a widget that has already been disposed during the await. '
//         'Consider using a parent context instead.',
//       ),
//     ]);
//   }
//   return true;
// }

// class _BlurredDialog<T> extends PopupRoute<T> {
//   _BlurredDialog({
//     required BuildContext context,
//     required WidgetBuilder builder,
//     bool barrierDismissible = true,
//     bool useSafeArea = true,
//     Color? barrierColor = const Color(0x80000000),
//     String? barrierLabel,
//     CapturedThemes? themes,
//     Duration transitionDuration = const Duration(milliseconds: 180),
//     RouteTransitionsBuilder? transitionBuilder,
//     super.settings,
//     super.requestFocus,
//     this.anchorPoint,
//     super.traversalEdgeBehavior,
//     super.directionalTraversalEdgeBehavior,
//     this.fullscreenDialog = false,
//   }) : _builder = builder,
//        _themes = themes,
//        _barrierDismissible = barrierDismissible,
//        _barrierLabel =
//            barrierLabel ??
//            MaterialLocalizations.of(context).modalBarrierDismissLabel,
//        _useSafeArea = useSafeArea,
//        _barrierColor = barrierColor,
//        _transitionDuration = transitionDuration;

//   final WidgetBuilder _builder;

//   final CapturedThemes? _themes;

//   final bool _useSafeArea;

//   @override
//   bool get barrierDismissible => _barrierDismissible;
//   final bool _barrierDismissible;

//   @override
//   String? get barrierLabel => _barrierLabel;
//   final String? _barrierLabel;

//   @override
//   Color? get barrierColor => _barrierColor;
//   final Color? _barrierColor;

//   @override
//   Duration get transitionDuration => _transitionDuration;
//   final Duration _transitionDuration;

//   final Offset? anchorPoint;

//   @override
//   final bool fullscreenDialog;

//   @override
//   Widget buildPage(
//     BuildContext context,
//     Animation<double> animation,
//     Animation<double> secondaryAnimation,
//   ) {
//     final Widget pageChild = Builder(builder: _builder);
//     Widget dialog = _themes?.wrap(pageChild) ?? pageChild;

//     if (_useSafeArea) {
//       dialog = SafeArea(child: dialog);
//     }

//     return Semantics(
//       scopesRoute: true,
//       explicitChildNodes: true,
//       child: DisplayFeatureSubScreen(
//         anchorPoint: anchorPoint,
//         child: dialog,
//       ),
//     );
//   }

//   @override
//   Widget buildTransitions(
//     BuildContext context,
//     Animation<double> animation,
//     Animation<double> secondaryAnimation,
//     Widget child,
//   ) {
//     final curved = CurvedAnimation(
//       parent: animation,
//       curve: Curves.easeOutBack,
//     );
//     return BackdropFilter(
//       filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
//       child: FadeTransition(
//         opacity: animation,
//         child: ScaleTransition(
//           scale: Tween<double>(begin: 0.9, end: 1.0).animate(curved),
//           child: child,
//         ),
//       ),
//     );
//   }
// }