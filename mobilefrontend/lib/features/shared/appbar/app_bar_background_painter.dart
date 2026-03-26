import 'package:flutter/material.dart';

class AppBarBackgroundPainter extends CustomPainter {
  final double curveHeight;
  const AppBarBackgroundPainter({this.curveHeight = 24});

  @override
  void paint(Canvas canvas, Size size) {
    const int lines = 10;
    const double gap = 10;

    for (int i = 0; i < lines; i++) {
      final double t = i / (lines - 1);
      final double ease = 1 - (t * t);
      final double alpha = 0.02 + 0.14 * ease;

      final double strokeW = 1.6 * ease;

      final stroke = Paint()
        ..color = Colors.white.withValues(alpha: alpha.clamp(0.0, 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeW;

      final y = (size.height + curveHeight) - i * gap;
      final p = Path()
        ..moveTo(0, y)
        ..quadraticBezierTo(
          size.width * 0.5,
          y - 100,
          size.width,
          y,
        );
      canvas.drawPath(p, stroke);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
