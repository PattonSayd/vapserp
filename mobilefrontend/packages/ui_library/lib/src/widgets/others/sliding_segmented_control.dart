import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class SlidingSegmentedControl<T> extends StatefulWidget {
  const SlidingSegmentedControl({
    super.key,
    required this.children,
    required this.onValueChanged,
    this.initialValue,
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOut,
    this.innerPadding = const EdgeInsets.all(2.0),
    this.padding = 12,
    this.decoration,
    this.thumbDecoration,
    this.isStretch = false,
    this.clipBehavior = Clip.none,
    this.height = 40,
  }) : assert(children.length != 0);

  final BoxDecoration? decoration;
  final BoxDecoration? thumbDecoration;
  final Map<T, Widget> children;
  final ValueChanged<T> onValueChanged;
  final Duration duration;
  final Curve curve;
  final EdgeInsets innerPadding;
  final double padding;
  final bool isStretch;
  final T? initialValue;
  final Clip clipBehavior;
  final double? height;

  @override
  State<SlidingSegmentedControl<T>> createState() =>
      _SlidingSegmentedControlState();
}

class _SlidingSegmentedControlState<T>
    extends State<SlidingSegmentedControl<T>> {
  T? current;
  double? height;
  double offset = 0.0;
  Map<T?, double> sizes = {};
  bool hasTouch = false;
  double? maxSize;
  List<_Cache<T>> cacheItems = [];

  @override
  void initState() {
    super.initState();
    initialize();
  }

  @override
  void didUpdateWidget(covariant SlidingSegmentedControl<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    final changeInitial = oldWidget.initialValue != widget.initialValue;

    final changeChildrenLength =
        oldWidget.children.length != widget.children.length;

    if (changeInitial || changeChildrenLength) {
      hasTouch = true;
      initialize(oldCurrent: current, isChangeInitial: changeInitial);
      for (final cache in cacheItems) {
        calculateSize(
          size: cache.size,
          item: cache.item,
          isCacheEnabled: false,
        );
      }
    }
  }

  void initialize({
    T? oldCurrent,
    bool isChangeInitial = false,
  }) {
    final List<T?> list = widget.children.keys.toList();
    final index = list.indexOf(widget.initialValue);
    final keys = list.toList();

    if (!isChangeInitial && oldCurrent != null) {
      current = oldCurrent;
    } else {
      if (widget.initialValue != null) {
        current = keys[index];
      } else {
        current = keys.first;
      }
    }
  }

  void calculateSize({
    required Size size,
    required MapEntry<T?, Widget> item,
    required bool isCacheEnabled,
  }) {
    height ??= size.height;
    final Map<T?, double> temp = {};
    temp.putIfAbsent(item.key, () => size.width);

    setState(() {
      if (isCacheEnabled) {
        cacheItems.add(_Cache<T>(item: item, size: size));
      }
      sizes = {...sizes, ...temp};

      final cOffset = computeOffset<T>(
        current: current,
        items: widget.children.keys.toList(),
        sizes: sizes.values.toList(),
      );
      offset = cOffset;
    });
  }

  void onTapItem(MapEntry<T?, Widget> item) {
    if (!hasTouch) {
      setState(() => hasTouch = true);
    }
    setState(() => current = item.key);
    final List<T?> keys = widget.children.keys.toList();
    final cOffset = computeOffset<T>(
      current: current,
      items: keys,
      sizes: sizes.values.toList(),
    );
    setState(() => offset = cOffset);
    final value = keys[keys.indexOf(current)] as T;
    widget.onValueChanged(value);
  }

  Widget _segmentItem(MapEntry<T, Widget> item) {
    return GestureDetector(
      onTap: () => onTapItem(item),
      child: Container(
        height: widget.height,
        padding: EdgeInsets.symmetric(horizontal: widget.padding),
        child: Center(child: item.value),
      ),
    );
  }

  Widget layout() {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    BoxDecoration? effectiveDecoration = widget.decoration;

    if (widget.decoration == null) {
      effectiveDecoration = BoxDecoration(
        color: isLight
            ? theme.colorScheme.surfaceContainerLow
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(25),
      );
    }

    BoxDecoration? effectiveThumbDecoration = widget.thumbDecoration;

    if (widget.thumbDecoration == null) {
      effectiveThumbDecoration = BoxDecoration(
        color: isLight
            ? theme.colorScheme.surfaceBright
            : theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          if (isLight)
            BoxShadow(
              color: theme.colorScheme.shadow.withValues(alpha: 0.1),
              blurRadius: 6.0,
              spreadRadius: 0.0,
              offset: const Offset(0.0, 1.0),
            ),
        ],
      );
    }

    return Container(
      clipBehavior: widget.clipBehavior,
      decoration: effectiveDecoration,
      padding: widget.innerPadding,
      child: Stack(
        children: [
          _AnimationPanel<T>(
            hasTouch: hasTouch,
            offset: offset,
            height: height,
            width: sizes[current],
            duration: widget.duration,
            curve: widget.curve,
            decoration: effectiveThumbDecoration,
          ),
          Row(
            children: [
              for (final item in widget.children.entries) ...[
                _MeasureSize(
                  onChange: (value) {
                    calculateSize(
                      size: value,
                      item: item,
                      isCacheEnabled: true,
                    );
                  },
                  child: widget.isStretch
                      ? Expanded(child: _segmentItem(item))
                      : _segmentItem(item),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.isStretch)
              Expanded(
                child: layout(),
              )
            else
              layout(),
          ],
        );
      },
    );
  }
}

class _AnimationPanel<T> extends StatelessWidget {
  const _AnimationPanel({
    super.key,
    required this.offset,
    required this.width,
    required this.height,
    required this.hasTouch,
    required this.duration,
    required this.curve,
    this.decoration,
  });

  final double offset;
  final double? width;
  final double? height;
  final Duration duration;
  final Curve curve;
  final bool hasTouch;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final overrideOffset = isRtl ? offset * -1 : offset;

    return AnimatedContainer(
      transform: Matrix4.translationValues(overrideOffset, 0, 0),
      duration: hasTouch == false ? Duration.zero : duration,
      curve: curve,
      width: width,
      decoration: decoration,
      height: height,
    );
  }
}

class _Cache<T> {
  final MapEntry<T?, Widget> item;
  final Size size;

  const _Cache({
    required this.item,
    required this.size,
  });

  @override
  bool operator ==(Object other) {
    if (other is _Cache) {
      return identical(size, other.size) && identical(item, other.item);
    }
    return false;
  }

  @override
  int get hashCode => size.hashCode ^ item.hashCode;
}

double computeOffset<T>({
  required List<double> sizes,
  required List<T?> items,
  T? current,
}) {
  if (sizes.isNotEmpty && sizes.length == items.length) {
    return sizes
        .getRange(0, items.indexOf(current))
        .fold<double>(0, (previousValue, element) => previousValue + element);
  } else {
    return 0;
  }
}

class _MeasureSize extends StatefulWidget {
  final Widget child;
  final Function(Size size) onChange;

  const _MeasureSize({
    required this.onChange,
    required this.child,
  });

  @override
  State<_MeasureSize> createState() => _MeasureSizeState();
}

class _MeasureSizeState extends State<_MeasureSize> {
  @override
  Widget build(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback(postFrameCallback);
    return Container(
      key: widgetKey,
      child: widget.child,
    );
  }

  GlobalKey<State<StatefulWidget>> widgetKey = GlobalKey();
  Size? oldSize;

  void postFrameCallback(Duration d) {
    final context = widgetKey.currentContext;
    if (context == null) return;

    final Size? newSize = context.size;
    if (oldSize == newSize) return;

    oldSize = newSize;
    widget.onChange(newSize ?? Size.zero);
  }
}
