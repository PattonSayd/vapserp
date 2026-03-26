import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

typedef TextFieldWithArgs =
    Widget Function(
      TextEditingController controller,
      VoidCallback onFieldTap,
      bool showDropdown,
      ValueSetter<bool> close,
    );

typedef OpenViewBuilder<T> =
    Widget Function(
      List<T> options,
      ValueChanged<T> onSelected,
      TextEditingController controller,
    );

class AutocompleteAnchor<T> extends StatefulWidget {
  final List<T> options;
  final T? initValue;
  final String Function(T) getString;
  final ValueSetter<String> onSearch;
  final TextFieldWithArgs fieldBuilder;
  final OpenViewBuilder<T> openViewBuilder;
  final ValueChanged<T>? onSelected;
  final String? hintText;
  final Widget Function(TextEditingController controller, VoidCallback close)?
  emptyDropDown;

  const AutocompleteAnchor({
    super.key,
    required this.options,
    required this.initValue,
    required this.getString,
    required this.onSearch,
    required this.fieldBuilder,
    required this.openViewBuilder,
    this.onSelected,
    this.hintText,
    this.emptyDropDown,
  });

  @override
  State<AutocompleteAnchor<T>> createState() => _AutocompleteAnchorState<T>();
}

class _AutocompleteAnchorState<T> extends State<AutocompleteAnchor<T>>
    with WidgetsBindingObserver {
  final _controller = TextEditingController();
  bool _showDropdown = false;

  final _optionsStrCtr = StreamController<List<T>>.broadcast();

  OverlayEntry? _overlayEntry;

  final _positionForm = ValueNotifier(const _PositionForm());

  void _insertOverlay(BuildContext context) {
    _overlayEntry?.remove();

    _positionForm.value = _PositionForm.fromRect(context._globalPaintBounds);

    if (!_positionForm.value.valid) return;

    _overlayEntry = OverlayEntry(
      builder: (_) {
        return ValueListenableBuilder<_PositionForm>(
          valueListenable: _positionForm,
          builder: (context, positionForm, child) {
            final future = Future.wait([
              WidgetsBinding.instance.waitUntilFirstFrameRasterized,
              WidgetsBinding.instance.waitUntilFirstFrameRasterized,
            ]);

            return SizedBox.fromSize(
              size: MediaQuery.sizeOf(context),
              child: FutureBuilder(
                future: future,
                builder: (_, __) {
                  return LayoutBuilder(
                    builder: (layerCtx, ct) {
                      final bounds = layerCtx._globalPaintBounds;
                      if (bounds == null) return const SizedBox.shrink();
                      final pos = _PositionForm.fromRect(bounds);
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          _CustomGestureDetector(
                            onTap: _tapOutside,
                            ignoredArea: positionForm.area,
                            child: const SizedBox.expand(),
                          ),
                          positionForm.wrapAreaUnder(
                            basePosition: pos,
                            child: Material(
                              color: Colors.transparent,
                              child: _buildDropdown(),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            );
          },
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _showDropdown = false;
  }

  void _showOverlay() {
    _showDropdown = true;
    _insertOverlay(context);
  }

  _updateInitValue() {
    final value = widget.initValue;
    _controller.text = value != null ? widget.getString(value) : '';
  }

  void _filterOptions() {
    final query = _controller.text;

    widget.onSearch(query);
  }

  void _onFieldTap() {
    setState(() {
      _showOverlay();
    });
  }

  void _onSelect(T option) {
    _postSelectAction();
    widget.onSelected?.call(option);
  }

  void _postSelectAction() {
    const duration = Duration(milliseconds: 150);
    Future.delayed(duration).then((value) {
      setState(() {
        _removeOverlay();
      });
    });
    FocusScope.of(context).unfocus();
  }

  void _tapOutside() {
    setState(() {
      FocusScope.of(context).unfocus();
      _removeOverlay();
    });
  }

  void _updatePosition() {
    if (!_showDropdown) return;
    if (!mounted) return;

    final positionForm = _PositionForm.fromRect(context._globalPaintBounds);

    if (_positionForm.value == positionForm) return;

    _positionForm.value = positionForm;
  }

  void _onFrameCallback(Duration timeStamp) {
    _updatePosition();
    WidgetsBinding.instance.scheduleFrameCallback(_onFrameCallback);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final value = widget.initValue;
    _controller.text = value != null ? widget.getString(value) : '';
    _controller.addListener(_filterOptions);
    WidgetsBinding.instance.scheduleFrameCallback(_onFrameCallback);
  }

  @override
  void didChangeTextScaleFactor() {
    if (_showDropdown) {
      _insertOverlay(context);
    }
  }

  @override
  void didUpdateWidget(AutocompleteAnchor<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (oldWidget.options != widget.options && _showDropdown) {
        _optionsStrCtr.add(widget.options);
      }
      if (oldWidget.initValue != widget.initValue) {
        _updateInitValue();
      }
    });
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _controller.removeListener(_filterOptions);
    _controller.dispose();
    _optionsStrCtr.close();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final child = widget.fieldBuilder.call(
      _controller,
      _onFieldTap,
      _showDropdown,
      (value) => value ? _tapOutside() : _onFieldTap(),
    );

    return child;
  }

  Widget _buildDropdown() {
    return StreamBuilder<List<T>>(
      stream: _optionsStrCtr.stream,
      builder: (context, snapshot) {
        final options = snapshot.data ?? widget.options;

        if (options.isEmpty) {
          return widget.emptyDropDown?.call(_controller, _removeOverlay) ??
              const SizedBox.shrink();
        }

        final child = widget.openViewBuilder.call(
          options,
          _onSelect,
          _controller,
        );

        return ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 200),
          child: child,
        );
      },
    );
  }
}

extension _GlobalPaintBounds on BuildContext {
  Rect? get _globalPaintBounds {
    final renderObject = findRenderObject();

    if (renderObject is! RenderBox || !renderObject.hasSize) return null;

    final topLeft = renderObject.localToGlobal(Offset.zero);
    final point = renderObject.size.bottomRight(Offset.zero);
    final bottomRight = renderObject.localToGlobal(point);

    return Rect.fromPoints(topLeft, bottomRight);
  }
}

class _CustomGestureDetector extends StatelessWidget {
  final Widget child;
  final Rect ignoredArea;
  final VoidCallback onTap;

  const _CustomGestureDetector({
    required this.child,
    required this.ignoredArea,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return RawGestureDetector(
      behavior: HitTestBehavior.translucent,
      gestures: <Type, GestureRecognizerFactory>{
        _CustomTapGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<_CustomTapGestureRecognizer>(
              () {
                return _CustomTapGestureRecognizer(
                  onTap: onTap,
                  ignoredArea: ignoredArea,
                );
              },
              (_CustomTapGestureRecognizer instance) {},
            ),
      },
      child: child,
    );
  }
}

class _CustomTapGestureRecognizer extends TapGestureRecognizer {
  final Rect ignoredArea;

  _CustomTapGestureRecognizer({
    required VoidCallback onTap,
    required this.ignoredArea,
  }) : super() {
    this.onTap = onTap;
  }

  @override
  void addAllowedPointer(PointerDownEvent event) {
    if (ignoredArea.contains(event.position)) {
      return;
    }
    super.addAllowedPointer(event);
  }
}

class _PositionForm {
  final Size size;
  final Offset bottomLeft;
  final Offset bottomRight;

  const _PositionForm([
    this.size = Size.zero,
    this.bottomLeft = Offset.zero,
    this.bottomRight = Offset.zero,
  ]);

  factory _PositionForm.fromRect(Rect? globalPaintBounds) {
    final size = globalPaintBounds?.size;
    final bottomLeft = globalPaintBounds?.bottomLeft;
    final bottomRight = globalPaintBounds?.bottomRight;

    if (bottomLeft == null || bottomRight == null || size == null) {
      return const _PositionForm();
    }

    return _PositionForm(size, bottomLeft, bottomRight);
  }
  bool get valid => this != const _PositionForm();

  Rect get area {
    return Rect.fromPoints(
      Offset(
        bottomLeft.dx,
        bottomLeft.dy - size.height,
      ),
      Offset(
        bottomLeft.dx + size.width,
        bottomLeft.dy,
      ),
    );
  }

  Widget wrapAreaUnder({
    Widget child = const SizedBox.shrink(),
    _PositionForm basePosition = const _PositionForm(),
  }) {
    final top = bottomLeft.dy;
    final leftGlobal = basePosition.bottomLeft.dx;
    final rightGlobal = leftGlobal + basePosition.size.width;
    final leftElement = bottomLeft.dx;
    final rightElement = leftElement + size.width;
    final left = leftElement - leftGlobal;
    final right = rightGlobal - rightElement;

    return Positioned(
      top: top,
      left: left,
      right: right,
      child: child,
    );
  }

  @override
  operator ==(Object other) =>
      other is _PositionForm &&
      other.bottomLeft == bottomLeft &&
      other.bottomRight == bottomRight &&
      other.size == size;

  @override
  int get hashCode => (bottomLeft + bottomRight).hashCode;
}
