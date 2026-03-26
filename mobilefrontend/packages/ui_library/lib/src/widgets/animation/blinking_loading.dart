import 'dart:math';
import 'package:flutter/material.dart';

class BlinkingLoading extends StatefulWidget {
  final double size;
  final Color? color;

  const BlinkingLoading({
    super.key,
    this.size = 36,
    this.color,
  });

  @override
  State<BlinkingLoading> createState() => _BlinkingLoadingState();
}

class _BlinkingLoadingState extends State<BlinkingLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;
    return CustomPaint(
      size: Size.square(widget.size),
      painter: _BlinkingSegmentsPainter(progress: _controller, color: color),
    );
  }
}

class _BlinkingSegmentsPainter extends CustomPainter {
  final Animation<double> progress;
  final Color color;
  _BlinkingSegmentsPainter({required this.progress, required this.color})
    : super(repaint: progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 3.4;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.butt;

    const segmentCount = 12;
    for (int i = 0; i < segmentCount; i++) {
      final angle = 2 * pi * i / segmentCount;
      paint.color = color.withValues(
        alpha: ((i / segmentCount + progress.value) % 1.0) > 0.4 ? 1.0 : 0.12,
      );

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        angle,
        pi / segmentCount,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_) => true;
}
