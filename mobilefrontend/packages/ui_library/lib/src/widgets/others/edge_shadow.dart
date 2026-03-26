import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class EdgeShadow extends SingleChildRenderObjectWidget {
  const EdgeShadow({
    super.key,
    required Widget child,
    this.shadowWidth = 20.0,
  }) : super(child: child);

  final double shadowWidth;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderEdgeShadow(shadowWidth);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    // ignore: library_private_types_in_public_api
    _RenderEdgeShadow renderObject,
  ) {
    renderObject.shadowWidth = shadowWidth;
  }
}

class _RenderEdgeShadow extends RenderProxyBox {
  _RenderEdgeShadow(this._shadowWidth);

  double _shadowWidth;

  static const List<Color> _colors = [
    Color.fromRGBO(255, 255, 255, 1.0),
    Color.fromRGBO(255, 255, 255, 0.9),
    Color.fromRGBO(255, 255, 255, 0.6),
    Color.fromRGBO(255, 255, 255, 0.3),
    Color.fromRGBO(255, 255, 255, 0.1),
    Color.fromRGBO(255, 255, 255, 0.0),
  ];

  static const List<double> _stops = [0.0, 0.2, 0.4, 0.6, 0.8, 1.0];

  static const LinearGradient _leftGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: _colors,
    stops: _stops,
  );

  static const LinearGradient _rightGradient = LinearGradient(
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
    colors: _colors,
    stops: _stops,
  );

  late Paint _leftPaint;
  late Paint _rightPaint;
  Size? _cachedSize;

  set shadowWidth(double value) {
    if (_shadowWidth != value) {
      _shadowWidth = value;
      _cachedSize = null;
      markNeedsPaint();
    }
  }

  void _updatePaints(Size size, Offset offset) {
    if (_cachedSize == size) return;

    _leftPaint = Paint()
      ..shader = _leftGradient.createShader(
        Rect.fromLTWH(offset.dx, offset.dy, _shadowWidth, size.height),
      );

    _rightPaint = Paint()
      ..shader = _rightGradient.createShader(
        Rect.fromLTWH(
          offset.dx + size.width - _shadowWidth,
          offset.dy,
          _shadowWidth,
          size.height,
        ),
      );

    _cachedSize = size;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);

    _updatePaints(size, offset);

    final Canvas canvas = context.canvas;

    // Left edge shadow
    canvas.drawRect(
      Rect.fromLTWH(offset.dx, offset.dy, _shadowWidth, size.height),
      _leftPaint,
    );

    // Right edge shadow
    canvas.drawRect(
      Rect.fromLTWH(
        offset.dx + size.width - _shadowWidth,
        offset.dy,
        _shadowWidth,
        size.height,
      ),
      _rightPaint,
    );
  }
}
