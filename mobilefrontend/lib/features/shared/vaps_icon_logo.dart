import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class _VapsIconLogoPainter extends CustomPainter {
  final List<Color> gradientColors;
  final List<double> gradientStops;
  final Alignment gradientBegin;
  final Alignment gradientEnd;
  final Color iconColor;
  final bool showBackground;
  final double? customWidth;
  final double? customHeight;
  final EdgeInsets padding;
  final BorderRadius borderRadius;

  const _VapsIconLogoPainter({
    this.gradientColors = const [Color(0xff2CC3E7), Color(0xff2570B8)],
    this.gradientStops = const [0.0, 1.0],
    this.gradientBegin = const Alignment(0.84, 0.0),
    this.gradientEnd = const Alignment(0.19, 0.96),
    this.iconColor = Colors.white,
    this.showBackground = true,
    this.customWidth,
    this.customHeight,
    this.padding = EdgeInsets.zero,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Применяем отступы
    final effectiveSize = Size(
      size.width - padding.horizontal,
      size.height - padding.vertical,
    );

    canvas.translate(padding.left, padding.top);

    // Используем кастомные размеры если они заданы
    final drawingSize = Size(
      customWidth ?? effectiveSize.width,
      customHeight ?? effectiveSize.height,
    );

    // Рисуем фон с градиентом только если showBackground = true
    if (showBackground) {
      Paint backgroundPaint = Paint()..style = PaintingStyle.fill;
      backgroundPaint.shader = ui.Gradient.linear(
        Offset(
          drawingSize.width * gradientBegin.x,
          drawingSize.height * gradientBegin.y,
        ),
        Offset(
          drawingSize.width * gradientEnd.x,
          drawingSize.height * gradientEnd.y,
        ),
        gradientColors,
        gradientStops,
      );

      // Создаем прямоугольник с закругленными углами
      RRect backgroundRect = RRect.fromRectAndCorners(
        Rect.fromLTWH(0, 0, drawingSize.width, drawingSize.height),
        topLeft: borderRadius.topLeft,
        topRight: borderRadius.topRight,
        bottomLeft: borderRadius.bottomLeft,
        bottomRight: borderRadius.bottomRight,
      );

      canvas.drawRRect(backgroundRect, backgroundPaint);
    }

    // Создаем клипинг для иконки, если есть borderRadius
    if (borderRadius != BorderRadius.zero) {
      RRect clipRect = RRect.fromRectAndCorners(
        Rect.fromLTWH(0, 0, drawingSize.width, drawingSize.height),
        topLeft: borderRadius.topLeft,
        topRight: borderRadius.topRight,
        bottomLeft: borderRadius.bottomLeft,
        bottomRight: borderRadius.bottomRight,
      );
      canvas.clipRRect(clipRect);
    }

    // Создаем общий Paint для всех путей
    Paint iconPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = iconColor;

    // Рисуем все пути логотипа
    _drawPath1(canvas, drawingSize, iconPaint);
    _drawPath2(canvas, drawingSize, iconPaint);
    _drawPath3(canvas, drawingSize, iconPaint);
    _drawPath4(canvas, drawingSize, iconPaint);
    _drawPath5(canvas, drawingSize, iconPaint);
  }

  void _drawPath1(Canvas canvas, Size size, Paint paint) {
    Path path = Path();
    path.moveTo(size.width * 0.9008125, size.height * 0.6100537);
    path.cubicTo(
      size.width * 0.8984824,
      size.height * 0.6045859,
      size.width * 0.8951660,
      size.height * 0.5997207,
      size.width * 0.8908984,
      size.height * 0.5955322,
    );
    path.cubicTo(
      size.width * 0.8847373,
      size.height * 0.5897041,
      size.width * 0.8771084,
      size.height * 0.5851338,
      size.width * 0.8682363,
      size.height * 0.5819414,
    );
    path.cubicTo(
      size.width * 0.8597002,
      size.height * 0.5788682,
      size.width * 0.8509072,
      size.height * 0.5765391,
      size.width * 0.8420908,
      size.height * 0.5750088,
    );
    path.lineTo(size.width * 0.8071182, size.height * 0.5688418);
    path.cubicTo(
      size.width * 0.8042168,
      size.height * 0.5683057,
      size.width * 0.8010244,
      size.height * 0.5676172,
      size.width * 0.7976191,
      size.height * 0.5667969,
    );
    path.cubicTo(
      size.width * 0.7947959,
      size.height * 0.5661074,
      size.width * 0.7923535,
      size.height * 0.5650039,
      size.width * 0.7903711,
      size.height * 0.5635059,
    );
    path.lineTo(size.width * 0.7900352, size.height * 0.5632754);
    path.cubicTo(
      size.width * 0.7884443,
      size.height * 0.5622803,
      size.width * 0.7872236,
      size.height * 0.5612197,
      size.width * 0.7864170,
      size.height * 0.5600937,
    );
    path.cubicTo(
      size.width * 0.7858115,
      size.height * 0.5592627,
      size.width * 0.7855098,
      size.height * 0.5580820,
      size.width * 0.7855098,
      size.height * 0.5565840,
    );
    path.cubicTo(
      size.width * 0.7855098,
      size.height * 0.5520020,
      size.width * 0.7873691,
      size.height * 0.5485908,
      size.width * 0.7914131,
      size.height * 0.5458027,
    );
    path.cubicTo(
      size.width * 0.7950088,
      size.height * 0.5432441,
      size.width * 0.7996914,
      size.height * 0.5415273,
      size.width * 0.8053594,
      size.height * 0.5407070,
    );
    path.cubicTo(
      size.width * 0.8115205,
      size.height * 0.5398105,
      size.width * 0.8180957,
      size.height * 0.5393516,
      size.width * 0.8249297,
      size.height * 0.5393516,
    );
    path.cubicTo(
      size.width * 0.8337002,
      size.height * 0.5393516,
      size.width * 0.8426172,
      size.height * 0.5403896,
      size.width * 0.8514336,
      size.height * 0.5424561,
    );
    path.cubicTo(
      size.width * 0.8602490,
      size.height * 0.5445234,
      size.width * 0.8694912,
      size.height * 0.5478477,
      size.width * 0.8789121,
      size.height * 0.5523525,
    );
    path.lineTo(size.width * 0.8829893, size.height * 0.5542988);
    path.lineTo(size.width * 0.8982803, size.height * 0.5227197);
    path.lineTo(size.width * 0.8943711, size.height * 0.5208066);
    path.cubicTo(
      size.width * 0.8812754,
      size.height * 0.5143877,
      size.width * 0.8688076,
      size.height * 0.5098828,
      size.width * 0.8573145,
      size.height * 0.5074219,
    );
    path.cubicTo(
      size.width * 0.8458545,
      size.height * 0.5049619,
      size.width * 0.8343838,
      size.height * 0.5037158,
      size.width * 0.8232158,
      size.height * 0.5037158,
    );
    path.cubicTo(
      size.width * 0.8120469,
      size.height * 0.5037158,
      size.width * 0.8014053,
      size.height * 0.5048857,
      size.width * 0.7917373,
      size.height * 0.5072041,
    );
    path.cubicTo(
      size.width * 0.7818350,
      size.height * 0.5095762,
      size.width * 0.7732764,
      size.height * 0.5134033,
      size.width * 0.7663203,
      size.height * 0.5185752,
    );
    path.cubicTo(
      size.width * 0.7604727,
      size.height * 0.5226650,
      size.width * 0.7557012,
      size.height * 0.5278916,
      size.width * 0.7521611,
      size.height * 0.5341025,
    );
    path.cubicTo(
      size.width * 0.7485430,
      size.height * 0.5404229,
      size.width * 0.7467168,
      size.height * 0.5479785,
      size.width * 0.7467168,
      size.height * 0.5565400,
    );
    path.cubicTo(
      size.width * 0.7467168,
      size.height * 0.5635820,
      size.width * 0.7477246,
      size.height * 0.5697598,
      size.width * 0.7497187,
      size.height * 0.5748994,
    );
    path.cubicTo(
      size.width * 0.7517354,
      size.height * 0.5800928,
      size.width * 0.7546025,
      size.height * 0.5846309,
      size.width * 0.7582324,
      size.height * 0.5883926,
    );
    path.lineTo(size.width * 0.7583223, size.height * 0.5884795);
    path.cubicTo(
      size.width * 0.7631162,
      size.height * 0.5931709,
      size.width * 0.7690645,
      size.height * 0.5969434,
      size.width * 0.7759873,
      size.height * 0.5996660,
    );
    path.cubicTo(
      size.width * 0.7826641,
      size.height * 0.6023008,
      size.width * 0.7901475,
      size.height * 0.6043135,
      size.width * 0.7982236,
      size.height * 0.6056582,
    );
    path.lineTo(size.width * 0.8362100, size.height * 0.6120879);
    path.cubicTo(
      size.width * 0.8409932,
      size.height * 0.6129951,
      size.width * 0.8455303,
      size.height * 0.6141211,
      size.width * 0.8496973,
      size.height * 0.6154551,
    );
    path.cubicTo(
      size.width * 0.8535732,
      size.height * 0.6166904,
      size.width * 0.8568887,
      size.height * 0.6182109,
      size.width * 0.8595547,
      size.height * 0.6199824,
    );
    path.cubicTo(
      size.width * 0.8611455,
      size.height * 0.6212832,
      size.width * 0.8623779,
      size.height * 0.6227490,
      size.width * 0.8633184,
      size.height * 0.6244434,
    );
    path.cubicTo(
      size.width * 0.8641924,
      size.height * 0.6260400,
      size.width * 0.8646406,
      size.height * 0.6280732,
      size.width * 0.8646406,
      size.height * 0.6304902,
    );
    path.cubicTo(
      size.width * 0.8646406,
      size.height * 0.6354541,
      size.width * 0.8629600,
      size.height * 0.6391719,
      size.width * 0.8595098,
      size.height * 0.6418623,
    );
    path.cubicTo(
      size.width * 0.8549287,
      size.height * 0.6451641,
      size.width * 0.8493838,
      size.height * 0.6474277,
      size.width * 0.8430430,
      size.height * 0.6485977,
    );
    path.cubicTo(
      size.width * 0.8362773,
      size.height * 0.6498447,
      size.width * 0.8277744,
      size.height * 0.6504785,
      size.width * 0.8177598,
      size.height * 0.6504785,
    );
    path.cubicTo(
      size.width * 0.7992881,
      size.height * 0.6504785,
      size.width * 0.7795723,
      size.height * 0.6464326,
      size.width * 0.7591621,
      size.height * 0.6384727,
    );
    path.lineTo(size.width * 0.7549053, size.height * 0.6368105);
    path.lineTo(size.width * 0.7423594, size.height * 0.6694824);
    path.lineTo(size.width * 0.7461787, size.height * 0.6711670);
    path.cubicTo(
      size.width * 0.7521162,
      size.height * 0.6737910,
      size.width * 0.7578965,
      size.height * 0.6761309,
      size.width * 0.7633857,
      size.height * 0.6781426,
    );
    path.cubicTo(
      size.width * 0.7689082,
      size.height * 0.6801660,
      size.width * 0.7746094,
      size.height * 0.6818281,
      size.width * 0.7803340,
      size.height * 0.6830742,
    );
    path.cubicTo(
      size.width * 0.7860469,
      size.height * 0.6843213,
      size.width * 0.7920293,
      size.height * 0.6852500,
      size.width * 0.7981006,
      size.height * 0.6858193,
    );
    path.cubicTo(
      size.width * 0.8041387,
      size.height * 0.6863877,
      size.width * 0.8109492,
      size.height * 0.6866826,
      size.width * 0.8183311,
      size.height * 0.6866826,
    );
    path.cubicTo(
      size.width * 0.8300488,
      size.height * 0.6866826,
      size.width * 0.8416426,
      size.height * 0.6855674,
      size.width * 0.8527891,
      size.height * 0.6833691,
    );
    path.cubicTo(
      size.width * 0.8642373,
      size.height * 0.6811064,
      size.width * 0.8742070,
      size.height * 0.6771475,
      size.width * 0.8823291,
      size.height * 0.6716260,
    );
    path.cubicTo(
      size.width * 0.8888818,
      size.height * 0.6673281,
      size.width * 0.8942256,
      size.height * 0.6616318,
      size.width * 0.8982129,
      size.height * 0.6547100,
    );
    path.cubicTo(
      size.width * 0.9022461,
      size.height * 0.6477119,
      size.width * 0.9042959,
      size.height * 0.6392490,
      size.width * 0.9042959,
      size.height * 0.6295498,
    );
    path.cubicTo(
      size.width * 0.9042959,
      size.height * 0.6220928,
      size.width * 0.9031201,
      size.height * 0.6155322,
      size.width * 0.9008008,
      size.height * 0.6100537,
    );
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPath2(Canvas canvas, Size size, Paint paint) {
    Path path = Path();
    path.moveTo(size.width * 0.7334121, size.height * 0.5521084);
    path.cubicTo(
      size.width * 0.7091592,
      size.height * 0.4900000,
      size.width * 0.6319209,
      size.height * 0.5128867,
      size.width * 0.5792041,
      size.height * 0.5087861,
    );
    path.lineTo(size.width * 0.5792041, size.height * 0.5460723);
    path.cubicTo(
      size.width * 0.5830918,
      size.height * 0.5460068,
      size.width * 0.6241582,
      size.height * 0.5461162,
      size.width * 0.6265225,
      size.height * 0.5460723,
    );
    path.cubicTo(
      size.width * 0.6362900,
      size.height * 0.5468926,
      size.width * 0.6713750,
      size.height * 0.5439297,
      size.width * 0.6798213,
      size.height * 0.5485986,
    );
    path.cubicTo(
      size.width * 0.6985176,
      size.height * 0.5562090,
      size.width * 0.7014521,
      size.height * 0.5806582,
      size.width * 0.6892422,
      size.height * 0.5955400,
    );
    path.cubicTo(
      size.width * 0.6790146,
      size.height * 0.6104219,
      size.width * 0.6355508,
      size.height * 0.6023740,
      size.width * 0.6205625,
      size.height * 0.6042988,
    );
    path.lineTo(size.width * 0.6205625, size.height * 0.5664873);
    path.lineTo(size.width * 0.5792041, size.height * 0.5664873);
    path.lineTo(size.width * 0.5792041, size.height * 0.6866797);
    path.lineTo(size.width * 0.6205625, size.height * 0.6866797);
    path.lineTo(size.width * 0.6205625, size.height * 0.6410273);
    path.cubicTo(
      size.width * 0.6391689,
      size.height * 0.6401426,
      size.width * 0.6779951,
      size.height * 0.6440459,
      size.width * 0.6948770,
      size.height * 0.6360527,
    );
    path.cubicTo(
      size.width * 0.7282363,
      size.height * 0.6242764,
      size.width * 0.7466865,
      size.height * 0.5842451,
      size.width * 0.7334121,
      size.height * 0.5521084,
    );
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPath3(Canvas canvas, Size size, Paint paint) {
    Path path = Path();
    path.moveTo(size.width * 0.4775703, size.height * 0.5098496);
    path.lineTo(size.width * 0.4387324, size.height * 0.5098496);
    path.lineTo(size.width * 0.3584365, size.height * 0.6866494);
    path.lineTo(size.width * 0.4006572, size.height * 0.6866494);
    path.lineTo(size.width * 0.4147266, size.height * 0.6558359);
    path.lineTo(size.width * 0.4149395, size.height * 0.6558359);
    path.lineTo(size.width * 0.4301973, size.height * 0.6202002);
    path.lineTo(size.width * 0.4301523, size.height * 0.6202002);
    path.lineTo(size.width * 0.4574629, size.height * 0.5523516);
    path.lineTo(size.width * 0.4855127, size.height * 0.6202002);
    path.lineTo(size.width * 0.4544824, size.height * 0.6202002);
    path.lineTo(size.width * 0.4392148, size.height * 0.6558359);
    path.lineTo(size.width * 0.5007471, size.height * 0.6558359);
    path.lineTo(size.width * 0.5150977, size.height * 0.6866494);
    path.lineTo(size.width * 0.5578662, size.height * 0.6866494);
    path.lineTo(size.width * 0.4775703, size.height * 0.5098496);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPath4(Canvas canvas, Size size, Paint paint) {
    Path path = Path();
    path.moveTo(size.width * 0.2618809, size.height * 0.6421709);
    path.lineTo(size.width * 0.2829971, size.height * 0.6859199);
    path.lineTo(size.width * 0.3280293, size.height * 0.6859199);
    path.lineTo(size.width * 0.5094795, size.height * 0.3144531);
    path.lineTo(size.width * 0.4900996, size.height * 0.3144531);
    path.cubicTo(
      size.width * 0.4836025,
      size.height * 0.3144531,
      size.width * 0.4771172,
      size.height * 0.3148359,
      size.width * 0.4706650,
      size.height * 0.3155898,
    );
    path.cubicTo(
      size.width * 0.4607617,
      size.height * 0.3167607,
      size.width * 0.4470840,
      size.height * 0.3188926,
      size.width * 0.4401162,
      size.height * 0.3222930,
    );
    path.cubicTo(
      size.width * 0.4284219,
      size.height * 0.3280010,
      size.width * 0.4165361,
      size.height * 0.3366396,
      size.width * 0.4091768,
      size.height * 0.3485137,
    );
    path.cubicTo(
      size.width * 0.4018164,
      size.height * 0.3603887,
      size.width * 0.2618809,
      size.height * 0.6421602,
      size.width * 0.2618809,
      size.height * 0.6421602,
    );
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPath5(Canvas canvas, Size size, Paint paint) {
    Path path = Path();
    path.moveTo(size.width * 0.2535957, size.height * 0.6267539);
    path.lineTo(size.width * 0.09570313, size.height * 0.3144531);
    path.lineTo(size.width * 0.1126406, size.height * 0.3144531);
    path.cubicTo(
      size.width * 0.1269678,
      size.height * 0.3144531,
      size.width * 0.1412617,
      size.height * 0.3160273,
      size.width * 0.1551523,
      size.height * 0.3194395,
    );
    path.cubicTo(
      size.width * 0.1624785,
      size.height * 0.3212324,
      size.width * 0.1694346,
      size.height * 0.3234854,
      size.width * 0.1733555,
      size.height * 0.3261426,
    );
    path.cubicTo(
      size.width * 0.1843340,
      size.height * 0.3335889,
      size.width * 0.1928809,
      size.height * 0.3386514,
      size.width * 0.2053936,
      size.height * 0.3624775,
    );
    path.cubicTo(
      size.width * 0.2179062,
      size.height * 0.3863037,
      size.width * 0.2977988,
      size.height * 0.5411143,
      size.width * 0.2977988,
      size.height * 0.5411143,
    );
    path.lineTo(size.width * 0.2535957, size.height * 0.6267539);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! _VapsIconLogoPainter) return true;

    return gradientColors != oldDelegate.gradientColors ||
        gradientStops != oldDelegate.gradientStops ||
        gradientBegin != oldDelegate.gradientBegin ||
        gradientEnd != oldDelegate.gradientEnd ||
        iconColor != oldDelegate.iconColor ||
        showBackground != oldDelegate.showBackground ||
        customWidth != oldDelegate.customWidth ||
        customHeight != oldDelegate.customHeight ||
        padding != oldDelegate.padding ||
        borderRadius != oldDelegate.borderRadius;
  }
}

class VapsIconLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final List<Color>? gradientColors;
  final List<double>? gradientStops;
  final Alignment? gradientBegin;
  final Alignment? gradientEnd;
  final Color? iconColor;
  final bool showBackground;
  final EdgeInsets padding;
  final BorderRadius? borderRadius;

  const VapsIconLogo({
    super.key,
    this.width,
    this.height,
    this.gradientColors,
    this.gradientStops,
    this.gradientBegin,
    this.gradientEnd,
    this.iconColor,
    this.showBackground = true,
    this.padding = EdgeInsets.zero,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width ?? 60, height ?? 60),
      painter: _VapsIconLogoPainter(
        gradientColors:
            gradientColors ??
            [const Color(0xff2CC3E7), const Color(0xff2570B8)],
        gradientStops: gradientStops ?? [0.0, 1.0],
        gradientBegin: gradientBegin ?? const Alignment(0.84, 0.0),
        gradientEnd: gradientEnd ?? const Alignment(0.19, 0.96),
        iconColor: iconColor ?? Colors.white,
        showBackground: showBackground,
        customWidth: width,
        customHeight: height,
        padding: padding,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
    );
  }
}
