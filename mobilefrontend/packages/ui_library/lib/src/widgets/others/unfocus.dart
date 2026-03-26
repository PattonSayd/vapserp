import 'package:flutter/material.dart';

class Unfocus extends StatelessWidget {
  const Unfocus._({
    super.key,
    required this.child,
    required Widget Function(BuildContext, Widget) builder,
  }) : _builder = builder;

  final Widget child;
  final Widget Function(BuildContext, Widget) _builder;

  const factory Unfocus({
    Key? key,
    required Widget child,
  }) = _UnfocusBase;

  const factory Unfocus.forced({
    Key? key,
    required Widget child,
  }) = _UnfocusForced;

  @override
  Widget build(BuildContext context) => _builder(context, child);
}

class _UnfocusBase extends Unfocus {
  const _UnfocusBase({
    super.key,
    required super.child,
  }) : super._(
         builder: _build,
       );

  static Widget _build(BuildContext context, Widget child) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: child,
    );
  }
}

class _UnfocusForced extends Unfocus {
  const _UnfocusForced({
    super.key,
    required super.child,
  }) : super._(
         builder: _build,
       );

  static Widget _build(BuildContext context, Widget child) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      child: child,
    );
  }
}
