import 'package:flutter/material.dart';

class InfoPopup extends StatefulWidget {
  final Widget icon;
  final Widget content;
  final Duration duration;
  final Curve curve;
  final double offsetY;
  final double offsetX;
  final double maxWidth;
  final EdgeInsets padding;
  final BoxDecoration? decoration;

  const InfoPopup({
    super.key,
    required this.icon,
    required this.content,
    this.duration = const Duration(milliseconds: 240),
    this.curve = Curves.easeOutCubic,
    this.offsetY = 8.0,
    this.offsetX = 0.0,
    this.maxWidth = 260.0,
    this.padding = const EdgeInsets.all(12),
    this.decoration,
  });

  @override
  State<InfoPopup> createState() => _InfoPopupState();
}

class _InfoPopupState extends State<InfoPopup>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  OverlayEntry? _entry;
  final GlobalKey _key = GlobalKey();

  bool get _isShown => _entry != null;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _fade = CurvedAnimation(parent: _controller, curve: widget.curve);
    _scale = Tween<double>(begin: 0.92, end: 1.0).animate(_fade);
  }

  @override
  void dispose() {
    _removeEntry();
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (_isShown) {
      _removeEntry();
    } else {
      _showEntry();
    }
  }

  void _showEntry() {
    final RenderBox renderBox =
        _key.currentContext!.findRenderObject() as RenderBox;
    final Size size = renderBox.size;
    final Offset topLeft = renderBox.localToGlobal(Offset.zero);

    _entry = OverlayEntry(
      builder: (context) {
        final ThemeData theme = Theme.of(context);
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _removeEntry,
          child: Stack(
            children: [
              Positioned(
                left: (topLeft.dx + widget.offsetX).clamp(
                  8.0,
                  MediaQuery.of(context).size.width - 8.0 - widget.maxWidth,
                ),
                top: topLeft.dy + size.height + widget.offsetY,
                child: Material(
                  type: MaterialType.transparency,
                  child: FadeTransition(
                    opacity: _fade,
                    child: ScaleTransition(
                      scale: _scale,
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: widget.maxWidth),
                        child: Container(
                          padding: widget.padding,
                          decoration:
                              widget.decoration ??
                              BoxDecoration(
                                color: theme.colorScheme.surfaceBright,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 6,
                                    color: theme.colorScheme.shadow.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                ],
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(20),
                                ),
                              ),
                          child: DefaultTextStyle(
                            style:
                                Theme.of(context).textTheme.bodyMedium ??
                                const TextStyle(fontSize: 14),
                            child: widget.content,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    Overlay.of(context).insert(_entry!);
    _controller.forward();
  }

  void _removeEntry() async {
    if (!_isShown) return;
    await _controller.reverse();
    _entry?.remove();
    _entry = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: _key,
      onTap: _toggle,
      behavior: HitTestBehavior.opaque,
      child: widget.icon,
    );
  }
}
