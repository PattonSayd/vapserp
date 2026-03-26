import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

extension type const WindowSize(Size _size) implements Size {
  static const _medium = 600.0;
  static const _expanded = 840.0;
  static const _large = 1200.0;
  static const _extraLarge = 1600.0;

  bool get isCompact => maybeMap(orElse: () => false, compact: () => true);

  bool get isMedium => maybeMap(orElse: () => false, medium: () => true);

  bool get isMediumOrLarger =>
      maybeMap(orElse: () => true, compact: () => false);

  bool get isExpanded => maybeMap(orElse: () => false, expanded: () => true);

  bool get isExpandedOrLarger =>
      maybeMap(orElse: () => true, compact: () => false, medium: () => false);

  bool get isLarge => maybeMap(orElse: () => false, large: () => true);

  bool get isLargeOrLarger =>
      maybeMap(orElse: () => false, large: () => true, extraLarge: () => true);

  bool get isExtraLarge =>
      maybeMap(orElse: () => false, extraLarge: () => true);

  T map<T>({
    required T Function() compact,
    required T Function() medium,
    required T Function() expanded,
    required T Function() large,
    required T Function() extraLarge,
  }) => switch (_size.width) {
    < _medium => compact(),
    < _expanded => medium(),
    < _large => expanded(),
    < _extraLarge => large(),
    _ => extraLarge(),
  };

  T maybeMap<T>({
    required T Function() orElse,
    T Function()? compact,
    T Function()? medium,
    T Function()? expanded,
    T Function()? large,
    T Function()? extraLarge,
  }) => map(
    compact: compact ?? orElse,
    medium: medium ?? orElse,
    expanded: expanded ?? orElse,
    large: large ?? orElse,
    extraLarge: extraLarge ?? orElse,
  );

  T mapWithLowerFallback<T>({
    required T Function() compact,
    T Function()? medium,
    T Function()? expanded,
    T Function()? large,
    T Function()? extraLarge,
  }) => map(
    compact: compact,
    medium: medium ?? compact,
    expanded: expanded ?? medium ?? compact,
    large: large ?? expanded ?? medium ?? compact,
    extraLarge: extraLarge ?? large ?? expanded ?? medium ?? compact,
  );
}

class WindowSizeScope extends StatelessWidget {
  const WindowSizeScope({required this.child, super.key});

  final Widget child;

  static WindowSize of(BuildContext context, {bool listen = true}) =>
      context.inhOf<_InheritedWindowSize>(listen: listen).windowSize;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return _InheritedWindowSize(windowSize: WindowSize(size), child: child);
  }
}

class _InheritedWindowSize extends InheritedWidget {
  const _InheritedWindowSize({required this.windowSize, required super.child});

  final WindowSize windowSize;

  @override
  bool updateShouldNotify(_InheritedWindowSize oldWidget) =>
      windowSize != oldWidget.windowSize;
}

class WindowsConstrainedLayout extends StatelessWidget {
  const WindowsConstrainedLayout({
    super.key,
    required this.child,
    this.maxMediumWidth = 500,
  });

  final Widget child;
  final double maxMediumWidth;

  @override
  Widget build(BuildContext context) {
    final windowSize = WindowSizeScope.of(context);
    final isMediumOrLarger = windowSize.isMediumOrLarger;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: isMediumOrLarger ? maxMediumWidth : double.infinity,
      ),
      child: child,
    );
  }
}

class WindowsClassLayout extends StatelessWidget {
  const WindowsClassLayout({
    super.key,
    required this.compact,
    this.medium,
    this.expanded,
  });

  final WidgetBuilder compact;
  final WidgetBuilder? medium;
  final WidgetBuilder? expanded;

  @override
  Widget build(BuildContext context) {
    final windowSize = WindowSizeScope.of(context);

    return windowSize.mapWithLowerFallback(
      compact: () => compact.call(context),
      medium: medium != null ? () => medium!.call(context) : null,
      expanded: expanded != null ? () => expanded!.call(context) : null,
    );
  }
}
