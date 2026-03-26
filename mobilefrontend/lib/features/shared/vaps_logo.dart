import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class VapsLogoPalette {
  final Color primaryBlue;
  final Color darkBlue;
  final Color strokeColor;
  final Color gradientStart;
  final Color gradientEnd;
  final Color lightBlueStart;
  final Color lightBlueEnd;
  final Color mediumBlueStart;
  final Color mediumBlueEnd;

  const VapsLogoPalette({
    this.primaryBlue = const Color(0xff064E9D),
    this.darkBlue = const Color(0xff05509F),
    this.strokeColor = const Color(0xff222960),
    this.gradientStart = const Color(0xff07519E),
    this.gradientEnd = const Color(0xff2AC2E6),
    this.lightBlueStart = const Color(0xff2470B7),
    this.lightBlueEnd = const Color(0xff36C3EA),
    this.mediumBlueStart = const Color(0xff0753A0),
    this.mediumBlueEnd = const Color(0xff117BBF),
  });

  static const VapsLogoPalette defaultBlue = VapsLogoPalette();

  static const VapsLogoPalette whiteScheme = VapsLogoPalette(
    primaryBlue: Color(0xFFF8F9FA),
    darkBlue: Color(0xFFE0E0E0),
    strokeColor: Color(0xFFBDBDBD),
    gradientStart: Color(0xFFF1F1F1),
    gradientEnd: Color(0xFFDADADA),
    lightBlueStart: Color(0xFFFFFFFF),
    lightBlueEnd: Color(0xFFEEEEEE),
    mediumBlueStart: Color(0xFFECECEC),
    mediumBlueEnd: Color(0xFFD6D6D6),
  );

  static const VapsLogoPalette greenScheme = VapsLogoPalette(
    primaryBlue: Color(0xff0D6E1D),
    darkBlue: Color(0xff0F7020),
    strokeColor: Color(0xff1B4D20),
    gradientStart: Color(0xff0F7020),
    gradientEnd: Color(0xff4AE66A),
    lightBlueStart: Color(0xff2A8C47),
    lightBlueEnd: Color(0xff66EA8A),
    mediumBlueStart: Color(0xff0F7020),
    mediumBlueEnd: Color(0xff2BA347),
  );

  static const VapsLogoPalette redScheme = VapsLogoPalette(
    primaryBlue: Color(0xff9D064E),
    darkBlue: Color(0xff9F0550),
    strokeColor: Color(0xff602229),
    gradientStart: Color(0xff9E0751),
    gradientEnd: Color(0xffE62A2A),
    lightBlueStart: Color(0xffB72470),
    lightBlueEnd: Color(0xffEA3636),
    mediumBlueStart: Color(0xffA00753),
    mediumBlueEnd: Color(0xffBF1117),
  );

  static const VapsLogoPalette purpleSchemeDark = VapsLogoPalette(
    primaryBlue: Color(0xffBA6EAB),
    darkBlue: Color(0xffA0589B),
    strokeColor: Color(0xff6C4A83),
    gradientStart: Color(0xff90496F),
    gradientEnd: Color(0xffD67EE8),
    lightBlueStart: Color(0xffB768A2),
    lightBlueEnd: Color(0xffE29DF0),
    mediumBlueStart: Color(0xff9D5494),
    mediumBlueEnd: Color(0xffC785E0),
  );

  static const VapsLogoPalette purpleScheme = VapsLogoPalette(
    primaryBlue: Color(0xff6B064E),
    darkBlue: Color(0xff6D0550),
    strokeColor: Color(0xff442260),
    gradientStart: Color(0xff6E0751),
    gradientEnd: Color(0xffC62AE6),
    lightBlueStart: Color(0xff8B2470),
    lightBlueEnd: Color(0xffD436EA),
    mediumBlueStart: Color(0xff700753),
    mediumBlueEnd: Color(0xff8F11BF),
  );
}

class VapsLogo extends StatelessWidget {
  final VapsLogoPalette? colors;
  final double? strokeWidth;
  final double? width;

  const VapsLogo({
    super.key,
    this.colors,
    this.strokeWidth,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final aspectRatio = 1.58;
    final w = width ?? 140;
    final h = w / aspectRatio;
    final isLight = Theme.brightnessOf(context) == Brightness.light;
    final logoColor = isLight
        ? VapsLogoPalette.defaultBlue
        : VapsLogoPalette.whiteScheme;

    return CustomPaint(
      size: Size(w, h),
      painter: _VapsLogoPainter(
        colors: colors ?? logoColor,
        strokeWidth: strokeWidth ?? 2.0,
      ),
    );
  }
}

class _VapsLogoPainter extends CustomPainter {
  final VapsLogoPalette colors;
  final double strokeWidth;

  _VapsLogoPainter({
    this.colors = VapsLogoPalette.defaultBlue,
    this.strokeWidth = 2.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidthNormalized =
        size.width * 0.002551020 * (strokeWidth / 2.0);

    Paint createFillPaint(Color color) => Paint()
      ..style = PaintingStyle.fill
      ..color = color;
    Paint createStrokePaint() => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidthNormalized
      ..color = colors.strokeColor;

    Path path_0 = Path();
    path_0.moveTo(size.width * 0.1913138, size.height * 0.8928687);
    path_0.cubicTo(
      size.width * 0.1913138,
      size.height * 0.8864242,
      size.width * 0.1921429,
      size.height * 0.8808485,
      size.width * 0.1937883,
      size.height * 0.8761616,
    );
    path_0.cubicTo(
      size.width * 0.1954337,
      size.height * 0.8714747,
      size.width * 0.1976148,
      size.height * 0.8675960,
      size.width * 0.2003316,
      size.height * 0.8645253,
    );
    path_0.cubicTo(
      size.width * 0.2036224,
      size.height * 0.8605253,
      size.width * 0.2076531,
      size.height * 0.8576162,
      size.width * 0.2123980,
      size.height * 0.8557778,
    );
    path_0.cubicTo(
      size.width * 0.2171429,
      size.height * 0.8539394,
      size.width * 0.2222832,
      size.height * 0.8530101,
      size.width * 0.2278061,
      size.height * 0.8530101,
    );
    path_0.cubicTo(
      size.width * 0.2333291,
      size.height * 0.8530101,
      size.width * 0.2389286,
      size.height * 0.8540000,
      size.width * 0.2446046,
      size.height * 0.8559798,
    );
    path_0.cubicTo(
      size.width * 0.2502806,
      size.height * 0.8579596,
      size.width * 0.2563520,
      size.height * 0.8615354,
      size.width * 0.2628571,
      size.height * 0.8666869,
    );
    path_0.lineTo(size.width * 0.2570408, size.height * 0.8861818);
    path_0.cubicTo(
      size.width * 0.2520918,
      size.height * 0.8823434,
      size.width * 0.2472959,
      size.height * 0.8795354,
      size.width * 0.2426403,
      size.height * 0.8777778,
    );
    path_0.cubicTo(
      size.width * 0.2379847,
      size.height * 0.8760202,
      size.width * 0.2333291,
      size.height * 0.8751313,
      size.width * 0.2286862,
      size.height * 0.8751313,
    );
    path_0.cubicTo(
      size.width * 0.2251020,
      size.height * 0.8751313,
      size.width * 0.2216837,
      size.height * 0.8755152,
      size.width * 0.2184311,
      size.height * 0.8762828,
    );
    path_0.cubicTo(
      size.width * 0.2151786,
      size.height * 0.8770505,
      size.width * 0.2124872,
      size.height * 0.8786667,
      size.width * 0.2103571,
      size.height * 0.8811313,
    );
    path_0.cubicTo(
      size.width * 0.2077423,
      size.height * 0.8840606,
      size.width * 0.2064286,
      size.height * 0.8879798,
      size.width * 0.2064286,
      size.height * 0.8928889,
    );
    path_0.cubicTo(
      size.width * 0.2064286,
      size.height * 0.8948889,
      size.width * 0.2067219,
      size.height * 0.8965455,
      size.width * 0.2072959,
      size.height * 0.8978586,
    );
    path_0.cubicTo(
      size.width * 0.2078827,
      size.height * 0.8991717,
      size.width * 0.2086990,
      size.height * 0.9003636,
      size.width * 0.2097704,
      size.height * 0.9014343,
    );
    path_0.cubicTo(
      size.width * 0.2110332,
      size.height * 0.9029697,
      size.width * 0.2125383,
      size.height * 0.9041010,
      size.width * 0.2142730,
      size.height * 0.9047879,
    );
    path_0.cubicTo(
      size.width * 0.2160077,
      size.height * 0.9054747,
      size.width * 0.2176658,
      size.height * 0.9060606,
      size.width * 0.2192219,
      size.height * 0.9065253,
    );
    path_0.lineTo(size.width * 0.2369643, size.height * 0.9115960);
    path_0.cubicTo(
      size.width * 0.2413265,
      size.height * 0.9128283,
      size.width * 0.2456122,
      size.height * 0.9146667,
      size.width * 0.2498342,
      size.height * 0.9171313,
    );
    path_0.cubicTo(
      size.width * 0.2540561,
      size.height * 0.9195960,
      size.width * 0.2576148,
      size.height * 0.9230505,
      size.width * 0.2605230,
      size.height * 0.9275152,
    );
    path_0.cubicTo(
      size.width * 0.2624617,
      size.height * 0.9305859,
      size.width * 0.2639668,
      size.height * 0.9341616,
      size.width * 0.2650255,
      size.height * 0.9382424,
    );
    path_0.cubicTo(
      size.width * 0.2660969,
      size.height * 0.9423232,
      size.width * 0.2666199,
      size.height * 0.9472121,
      size.width * 0.2666199,
      size.height * 0.9528889,
    );
    path_0.cubicTo(
      size.width * 0.2666199,
      size.height * 0.9602828,
      size.width * 0.2656888,
      size.height * 0.9665859,
      size.width * 0.2638265,
      size.height * 0.9718182,
    );
    path_0.cubicTo(
      size.width * 0.2619643,
      size.height * 0.9770505,
      size.width * 0.2595153,
      size.height * 0.9812727,
      size.width * 0.2564923,
      size.height * 0.9845051,
    );
    path_0.cubicTo(
      size.width * 0.2525765,
      size.height * 0.9888081,
      size.width * 0.2478571,
      size.height * 0.9918384,
      size.width * 0.2423342,
      size.height * 0.9936162,
    );
    path_0.cubicTo(
      size.width * 0.2368112,
      size.height * 0.9953737,
      size.width * 0.2311352,
      size.height * 0.9962626,
      size.width * 0.2253189,
      size.height * 0.9962626,
    );
    path_0.cubicTo(
      size.width * 0.2216327,
      size.height * 0.9962626,
      size.width * 0.2182908,
      size.height * 0.9960404,
      size.width * 0.2152806,
      size.height * 0.9955758,
    );
    path_0.cubicTo(
      size.width * 0.2122704,
      size.height * 0.9951111,
      size.width * 0.2093622,
      size.height * 0.9943838,
      size.width * 0.2065561,
      size.height * 0.9933939,
    );
    path_0.cubicTo(
      size.width * 0.2037372,
      size.height * 0.9924040,
      size.width * 0.2009821,
      size.height * 0.9910909,
      size.width * 0.1982653,
      size.height * 0.9894747,
    );
    path_0.cubicTo(
      size.width * 0.1955485,
      size.height * 0.9878586,
      size.width * 0.1926913,
      size.height * 0.9859798,
      size.width * 0.1896811,
      size.height * 0.9838384,
    );
    path_0.lineTo(size.width * 0.1944770, size.height * 0.9635758);
    path_0.cubicTo(
      size.width * 0.2051403,
      size.height * 0.9703232,
      size.width * 0.2153189,
      size.height * 0.9737172,
      size.width * 0.2250128,
      size.height * 0.9737172,
    );
    path_0.cubicTo(
      size.width * 0.2302423,
      size.height * 0.9737172,
      size.width * 0.2346556,
      size.height * 0.9731717,
      size.width * 0.2382398,
      size.height * 0.9721010,
    );
    path_0.cubicTo(
      size.width * 0.2418240,
      size.height * 0.9710303,
      size.width * 0.2449235,
      size.height * 0.9689495,
      size.width * 0.2475510,
      size.height * 0.9658788,
    );
    path_0.cubicTo(
      size.width * 0.2498724,
      size.height * 0.9629697,
      size.width * 0.2510459,
      size.height * 0.9588889,
      size.width * 0.2510459,
      size.height * 0.9536768,
    );
    path_0.cubicTo(
      size.width * 0.2510459,
      size.height * 0.9510707,
      size.width * 0.2507270,
      size.height * 0.9488485,
      size.width * 0.2501020,
      size.height * 0.9469899,
    );
    path_0.cubicTo(
      size.width * 0.2494770,
      size.height * 0.9451515,
      size.width * 0.2486224,
      size.height * 0.9435354,
      size.width * 0.2475638,
      size.height * 0.9421616,
    );
    path_0.cubicTo(
      size.width * 0.2460204,
      size.height * 0.9404848,
      size.width * 0.2441327,
      size.height * 0.9390505,
      size.width * 0.2419005,
      size.height * 0.9378990,
    );
    path_0.cubicTo(
      size.width * 0.2396811,
      size.height * 0.9367475,
      size.width * 0.2373087,
      size.height * 0.9357980,
      size.width * 0.2347959,
      size.height * 0.9350101,
    );
    path_0.lineTo(size.width * 0.2155102, size.height * 0.9297172);
    path_0.cubicTo(
      size.width * 0.2115434,
      size.height * 0.9286465,
      size.width * 0.2079464,
      size.height * 0.9270707,
      size.width * 0.2047066,
      size.height * 0.9249899,
    );
    path_0.cubicTo(
      size.width * 0.2014668,
      size.height * 0.9229091,
      size.width * 0.1987372,
      size.height * 0.9201212,
      size.width * 0.1965179,
      size.height * 0.9165859,
    );
    path_0.cubicTo(
      size.width * 0.1948724,
      size.height * 0.9138182,
      size.width * 0.1935969,
      size.height * 0.9105253,
      size.width * 0.1926786,
      size.height * 0.9066869,
    );
    path_0.cubicTo(
      size.width * 0.1917602,
      size.height * 0.9028485,
      size.width * 0.1913010,
      size.height * 0.8982424,
      size.width * 0.1913010,
      size.height * 0.8928687,
    );
    path_0.lineTo(size.width * 0.1913138, size.height * 0.8928687);
    path_0.close();

    canvas.drawPath(path_0, createStrokePaint());
    canvas.drawPath(path_0, createFillPaint(colors.primaryBlue));

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.3192730, size.height * 0.9937374);
    path_1.lineTo(size.width * 0.3192730, size.height * 0.9608081);
    path_1.lineTo(size.width * 0.2816071, size.height * 0.8555556);
    path_1.lineTo(size.width * 0.2994898, size.height * 0.8555556);
    path_1.lineTo(size.width * 0.3264541, size.height * 0.9347879);
    path_1.lineTo(size.width * 0.3277679, size.height * 0.9347879);
    path_1.lineTo(size.width * 0.3550255, size.height * 0.8555556);
    path_1.lineTo(size.width * 0.3720408, size.height * 0.8555556);
    path_1.lineTo(size.width * 0.3348214, size.height * 0.9608081);
    path_1.lineTo(size.width * 0.3348214, size.height * 0.9937374);
    path_1.lineTo(size.width * 0.3192602, size.height * 0.9937374);
    path_1.lineTo(size.width * 0.3192730, size.height * 0.9937374);
    path_1.close();

    canvas.drawPath(path_1, createStrokePaint());
    canvas.drawPath(path_1, createFillPaint(colors.primaryBlue));

    Path path_2 = Path();
    path_2.moveTo(size.width * 0.3884949, size.height * 0.8928687);
    path_2.cubicTo(
      size.width * 0.3884949,
      size.height * 0.8864242,
      size.width * 0.3893240,
      size.height * 0.8808485,
      size.width * 0.3909694,
      size.height * 0.8761616,
    );
    path_2.cubicTo(
      size.width * 0.3926148,
      size.height * 0.8714747,
      size.width * 0.3947959,
      size.height * 0.8675960,
      size.width * 0.3975128,
      size.height * 0.8645253,
    );
    path_2.cubicTo(
      size.width * 0.4008036,
      size.height * 0.8605253,
      size.width * 0.4048342,
      size.height * 0.8576162,
      size.width * 0.4095791,
      size.height * 0.8557778,
    );
    path_2.cubicTo(
      size.width * 0.4143240,
      size.height * 0.8539394,
      size.width * 0.4194643,
      size.height * 0.8530101,
      size.width * 0.4249872,
      size.height * 0.8530101,
    );
    path_2.cubicTo(
      size.width * 0.4305102,
      size.height * 0.8530101,
      size.width * 0.4361097,
      size.height * 0.8540000,
      size.width * 0.4417857,
      size.height * 0.8559798,
    );
    path_2.cubicTo(
      size.width * 0.4474617,
      size.height * 0.8579596,
      size.width * 0.4535332,
      size.height * 0.8615354,
      size.width * 0.4600383,
      size.height * 0.8666869,
    );
    path_2.lineTo(size.width * 0.4542219, size.height * 0.8861818);
    path_2.cubicTo(
      size.width * 0.4492730,
      size.height * 0.8823434,
      size.width * 0.4444770,
      size.height * 0.8795354,
      size.width * 0.4398214,
      size.height * 0.8777778,
    );
    path_2.cubicTo(
      size.width * 0.4351658,
      size.height * 0.8760202,
      size.width * 0.4305102,
      size.height * 0.8751313,
      size.width * 0.4258673,
      size.height * 0.8751313,
    );
    path_2.cubicTo(
      size.width * 0.4222832,
      size.height * 0.8751313,
      size.width * 0.4188648,
      size.height * 0.8755152,
      size.width * 0.4156122,
      size.height * 0.8762828,
    );
    path_2.cubicTo(
      size.width * 0.4123597,
      size.height * 0.8770505,
      size.width * 0.4096684,
      size.height * 0.8786667,
      size.width * 0.4075383,
      size.height * 0.8811313,
    );
    path_2.cubicTo(
      size.width * 0.4049235,
      size.height * 0.8840606,
      size.width * 0.4036097,
      size.height * 0.8879798,
      size.width * 0.4036097,
      size.height * 0.8928889,
    );
    path_2.cubicTo(
      size.width * 0.4036097,
      size.height * 0.8948889,
      size.width * 0.4039031,
      size.height * 0.8965455,
      size.width * 0.4044770,
      size.height * 0.8978586,
    );
    path_2.cubicTo(
      size.width * 0.4050638,
      size.height * 0.8991717,
      size.width * 0.4058801,
      size.height * 0.9003636,
      size.width * 0.4069515,
      size.height * 0.9014343,
    );
    path_2.cubicTo(
      size.width * 0.4082143,
      size.height * 0.9029697,
      size.width * 0.4097194,
      size.height * 0.9041010,
      size.width * 0.4114541,
      size.height * 0.9047879,
    );
    path_2.cubicTo(
      size.width * 0.4131888,
      size.height * 0.9054747,
      size.width * 0.4148469,
      size.height * 0.9060606,
      size.width * 0.4164031,
      size.height * 0.9065253,
    );
    path_2.lineTo(size.width * 0.4341454, size.height * 0.9115960);
    path_2.cubicTo(
      size.width * 0.4385077,
      size.height * 0.9128283,
      size.width * 0.4427934,
      size.height * 0.9146667,
      size.width * 0.4470153,
      size.height * 0.9171313,
    );
    path_2.cubicTo(
      size.width * 0.4512245,
      size.height * 0.9195960,
      size.width * 0.4547959,
      size.height * 0.9230505,
      size.width * 0.4577041,
      size.height * 0.9275152,
    );
    path_2.cubicTo(
      size.width * 0.4596429,
      size.height * 0.9305859,
      size.width * 0.4611480,
      size.height * 0.9341616,
      size.width * 0.4622066,
      size.height * 0.9382424,
    );
    path_2.cubicTo(
      size.width * 0.4632781,
      size.height * 0.9423232,
      size.width * 0.4638010,
      size.height * 0.9472121,
      size.width * 0.4638010,
      size.height * 0.9528889,
    );
    path_2.cubicTo(
      size.width * 0.4638010,
      size.height * 0.9602828,
      size.width * 0.4628699,
      size.height * 0.9665859,
      size.width * 0.4610077,
      size.height * 0.9718182,
    );
    path_2.cubicTo(
      size.width * 0.4591454,
      size.height * 0.9770505,
      size.width * 0.4566964,
      size.height * 0.9812727,
      size.width * 0.4536735,
      size.height * 0.9845051,
    );
    path_2.cubicTo(
      size.width * 0.4497577,
      size.height * 0.9888081,
      size.width * 0.4450383,
      size.height * 0.9918384,
      size.width * 0.4395153,
      size.height * 0.9936162,
    );
    path_2.cubicTo(
      size.width * 0.4339923,
      size.height * 0.9953737,
      size.width * 0.4283163,
      size.height * 0.9962626,
      size.width * 0.4225000,
      size.height * 0.9962626,
    );
    path_2.cubicTo(
      size.width * 0.4188138,
      size.height * 0.9962626,
      size.width * 0.4154719,
      size.height * 0.9960404,
      size.width * 0.4124617,
      size.height * 0.9955758,
    );
    path_2.cubicTo(
      size.width * 0.4094515,
      size.height * 0.9951111,
      size.width * 0.4065434,
      size.height * 0.9943838,
      size.width * 0.4037372,
      size.height * 0.9933939,
    );
    path_2.cubicTo(
      size.width * 0.4009184,
      size.height * 0.9924040,
      size.width * 0.3981633,
      size.height * 0.9910909,
      size.width * 0.3954464,
      size.height * 0.9894747,
    );
    path_2.cubicTo(
      size.width * 0.3927296,
      size.height * 0.9878586,
      size.width * 0.3898724,
      size.height * 0.9859798,
      size.width * 0.3868622,
      size.height * 0.9838384,
    );
    path_2.lineTo(size.width * 0.3916582, size.height * 0.9635758);
    path_2.cubicTo(
      size.width * 0.4023214,
      size.height * 0.9703232,
      size.width * 0.4125000,
      size.height * 0.9737172,
      size.width * 0.4221939,
      size.height * 0.9737172,
    );
    path_2.cubicTo(
      size.width * 0.4274235,
      size.height * 0.9737172,
      size.width * 0.4318367,
      size.height * 0.9731717,
      size.width * 0.4354209,
      size.height * 0.9721010,
    );
    path_2.cubicTo(
      size.width * 0.4390051,
      size.height * 0.9710303,
      size.width * 0.4421046,
      size.height * 0.9689495,
      size.width * 0.4447321,
      size.height * 0.9658788,
    );
    path_2.cubicTo(
      size.width * 0.4470536,
      size.height * 0.9629697,
      size.width * 0.4482270,
      size.height * 0.9588889,
      size.width * 0.4482270,
      size.height * 0.9536768,
    );
    path_2.cubicTo(
      size.width * 0.4482270,
      size.height * 0.9510707,
      size.width * 0.4479082,
      size.height * 0.9488485,
      size.width * 0.4472832,
      size.height * 0.9469899,
    );
    path_2.cubicTo(
      size.width * 0.4466582,
      size.height * 0.9451515,
      size.width * 0.4458036,
      size.height * 0.9435354,
      size.width * 0.4447449,
      size.height * 0.9421616,
    );
    path_2.cubicTo(
      size.width * 0.4431888,
      size.height * 0.9404848,
      size.width * 0.4413138,
      size.height * 0.9390505,
      size.width * 0.4390816,
      size.height * 0.9378990,
    );
    path_2.cubicTo(
      size.width * 0.4368622,
      size.height * 0.9367475,
      size.width * 0.4344898,
      size.height * 0.9357980,
      size.width * 0.4319770,
      size.height * 0.9350101,
    );
    path_2.lineTo(size.width * 0.4126913, size.height * 0.9297172);
    path_2.cubicTo(
      size.width * 0.4087245,
      size.height * 0.9286465,
      size.width * 0.4051276,
      size.height * 0.9270707,
      size.width * 0.4018878,
      size.height * 0.9249899,
    );
    path_2.cubicTo(
      size.width * 0.3986480,
      size.height * 0.9229091,
      size.width * 0.3959184,
      size.height * 0.9201212,
      size.width * 0.3936990,
      size.height * 0.9165859,
    );
    path_2.cubicTo(
      size.width * 0.3920536,
      size.height * 0.9138182,
      size.width * 0.3907781,
      size.height * 0.9105253,
      size.width * 0.3898597,
      size.height * 0.9066869,
    );
    path_2.cubicTo(
      size.width * 0.3889413,
      size.height * 0.9028485,
      size.width * 0.3884821,
      size.height * 0.8982424,
      size.width * 0.3884821,
      size.height * 0.8928687,
    );
    path_2.lineTo(size.width * 0.3884949, size.height * 0.8928687);
    path_2.close();

    canvas.drawPath(path_2, createStrokePaint());
    canvas.drawPath(path_2, createFillPaint(colors.primaryBlue));

    Path path_3 = Path();
    path_3.moveTo(size.width * 0.4789286, size.height * 0.8555556);
    path_3.lineTo(size.width * 0.5590434, size.height * 0.8555556);
    path_3.lineTo(size.width * 0.5590434, size.height * 0.8776566);
    path_3.lineTo(size.width * 0.5266199, size.height * 0.8776566);
    path_3.lineTo(size.width * 0.5266199, size.height * 0.9937374);
    path_3.lineTo(size.width * 0.5113520, size.height * 0.9937374);
    path_3.lineTo(size.width * 0.5113520, size.height * 0.8776566);
    path_3.lineTo(size.width * 0.4789286, size.height * 0.8776566);
    path_3.lineTo(size.width * 0.4789286, size.height * 0.8555556);
    path_3.close();

    canvas.drawPath(path_3, createStrokePaint());
    canvas.drawPath(path_3, createFillPaint(colors.primaryBlue));

    Path path_4 = Path();
    path_4.moveTo(size.width * 0.5772321, size.height * 0.8555556);
    path_4.lineTo(size.width * 0.6448469, size.height * 0.8555556);
    path_4.lineTo(size.width * 0.6448469, size.height * 0.8781212);
    path_4.lineTo(size.width * 0.5927934, size.height * 0.8781212);
    path_4.lineTo(size.width * 0.5927934, size.height * 0.9103636);
    path_4.lineTo(size.width * 0.6393240, size.height * 0.9103636);
    path_4.lineTo(size.width * 0.6393240, size.height * 0.9324646);
    path_4.lineTo(size.width * 0.5927934, size.height * 0.9324646);
    path_4.lineTo(size.width * 0.5927934, size.height * 0.9716162);
    path_4.lineTo(size.width * 0.6468878, size.height * 0.9716162);
    path_4.lineTo(size.width * 0.6468878, size.height * 0.9937172);
    path_4.lineTo(size.width * 0.5772321, size.height * 0.9937172);
    path_4.lineTo(size.width * 0.5772321, size.height * 0.8555354);
    path_4.lineTo(size.width * 0.5772321, size.height * 0.8555556);
    path_4.close();

    canvas.drawPath(path_4, createStrokePaint());
    canvas.drawPath(path_4, createFillPaint(colors.primaryBlue));

    Path path_5 = Path();
    path_5.moveTo(size.width * 0.6842474, size.height * 0.8555556);
    path_5.lineTo(size.width * 0.7150765, size.height * 0.9239596);
    path_5.lineTo(size.width * 0.7451786, size.height * 0.8555556);
    path_5.lineTo(size.width * 0.7619005, size.height * 0.8555556);
    path_5.lineTo(size.width * 0.7619005, size.height * 0.9937374);
    path_5.lineTo(size.width * 0.7463393, size.height * 0.9937374);
    path_5.lineTo(size.width * 0.7463393, size.height * 0.8924040);
    path_5.lineTo(size.width * 0.7457526, size.height * 0.8924040);
    path_5.lineTo(size.width * 0.7171684, size.height * 0.9566667);
    path_5.lineTo(size.width * 0.7115179, size.height * 0.9566667);
    path_5.lineTo(size.width * 0.6826531, size.height * 0.8924040);
    path_5.lineTo(size.width * 0.6820663, size.height * 0.8924040);
    path_5.lineTo(size.width * 0.6820663, size.height * 0.9937374);
    path_5.lineTo(size.width * 0.6673852, size.height * 0.9937374);
    path_5.lineTo(size.width * 0.6673852, size.height * 0.8555556);
    path_5.lineTo(size.width * 0.6842474, size.height * 0.8555556);
    path_5.close();

    canvas.drawPath(path_5, createStrokePaint());
    canvas.drawPath(path_5, createFillPaint(colors.primaryBlue));

    Path path_6 = Path();
    path_6.moveTo(size.width * 0.7821046, size.height * 0.8928687);
    path_6.cubicTo(
      size.width * 0.7821046,
      size.height * 0.8864242,
      size.width * 0.7829209,
      size.height * 0.8808485,
      size.width * 0.7845791,
      size.height * 0.8761616,
    );
    path_6.cubicTo(
      size.width * 0.7862245,
      size.height * 0.8714747,
      size.width * 0.7884056,
      size.height * 0.8675960,
      size.width * 0.7911224,
      size.height * 0.8645253,
    );
    path_6.cubicTo(
      size.width * 0.7944133,
      size.height * 0.8605253,
      size.width * 0.7984439,
      size.height * 0.8576162,
      size.width * 0.8031888,
      size.height * 0.8557778,
    );
    path_6.cubicTo(
      size.width * 0.8079337,
      size.height * 0.8539394,
      size.width * 0.8130740,
      size.height * 0.8530101,
      size.width * 0.8185969,
      size.height * 0.8530101,
    );
    path_6.cubicTo(
      size.width * 0.8241199,
      size.height * 0.8530101,
      size.width * 0.8297194,
      size.height * 0.8540000,
      size.width * 0.8353954,
      size.height * 0.8559798,
    );
    path_6.cubicTo(
      size.width * 0.8410714,
      size.height * 0.8579596,
      size.width * 0.8471429,
      size.height * 0.8615354,
      size.width * 0.8536480,
      size.height * 0.8666869,
    );
    path_6.lineTo(size.width * 0.8478316, size.height * 0.8861818);
    path_6.cubicTo(
      size.width * 0.8428827,
      size.height * 0.8823434,
      size.width * 0.8380867,
      size.height * 0.8795354,
      size.width * 0.8334311,
      size.height * 0.8777778,
    );
    path_6.cubicTo(
      size.width * 0.8287755,
      size.height * 0.8760202,
      size.width * 0.8241199,
      size.height * 0.8751313,
      size.width * 0.8194770,
      size.height * 0.8751313,
    );
    path_6.cubicTo(
      size.width * 0.8158929,
      size.height * 0.8751313,
      size.width * 0.8124745,
      size.height * 0.8755152,
      size.width * 0.8092219,
      size.height * 0.8762828,
    );
    path_6.cubicTo(
      size.width * 0.8059694,
      size.height * 0.8770505,
      size.width * 0.8032781,
      size.height * 0.8786667,
      size.width * 0.8011480,
      size.height * 0.8811313,
    );
    path_6.cubicTo(
      size.width * 0.7985332,
      size.height * 0.8840606,
      size.width * 0.7972194,
      size.height * 0.8879798,
      size.width * 0.7972194,
      size.height * 0.8928889,
    );
    path_6.cubicTo(
      size.width * 0.7972194,
      size.height * 0.8948889,
      size.width * 0.7975128,
      size.height * 0.8965455,
      size.width * 0.7980867,
      size.height * 0.8978586,
    );
    path_6.cubicTo(
      size.width * 0.7986735,
      size.height * 0.8991717,
      size.width * 0.7994898,
      size.height * 0.9003636,
      size.width * 0.8005612,
      size.height * 0.9014343,
    );
    path_6.cubicTo(
      size.width * 0.8018240,
      size.height * 0.9029697,
      size.width * 0.8033291,
      size.height * 0.9041010,
      size.width * 0.8050638,
      size.height * 0.9047879,
    );
    path_6.cubicTo(
      size.width * 0.8067985,
      size.height * 0.9054747,
      size.width * 0.8084566,
      size.height * 0.9060606,
      size.width * 0.8100128,
      size.height * 0.9065253,
    );
    path_6.lineTo(size.width * 0.8277551, size.height * 0.9115960);
    path_6.cubicTo(
      size.width * 0.8321173,
      size.height * 0.9128283,
      size.width * 0.8364031,
      size.height * 0.9146667,
      size.width * 0.8406250,
      size.height * 0.9171313,
    );
    path_6.cubicTo(
      size.width * 0.8448469,
      size.height * 0.9195960,
      size.width * 0.8484056,
      size.height * 0.9230505,
      size.width * 0.8513138,
      size.height * 0.9275152,
    );
    path_6.cubicTo(
      size.width * 0.8532526,
      size.height * 0.9305859,
      size.width * 0.8547577,
      size.height * 0.9341616,
      size.width * 0.8558163,
      size.height * 0.9382424,
    );
    path_6.cubicTo(
      size.width * 0.8568750,
      size.height * 0.9423232,
      size.width * 0.8574107,
      size.height * 0.9472121,
      size.width * 0.8574107,
      size.height * 0.9528889,
    );
    path_6.cubicTo(
      size.width * 0.8574107,
      size.height * 0.9602828,
      size.width * 0.8564796,
      size.height * 0.9665859,
      size.width * 0.8546173,
      size.height * 0.9718182,
    );
    path_6.cubicTo(
      size.width * 0.8527551,
      size.height * 0.9770505,
      size.width * 0.8503061,
      size.height * 0.9812727,
      size.width * 0.8472832,
      size.height * 0.9845051,
    );
    path_6.cubicTo(
      size.width * 0.8433673,
      size.height * 0.9888081,
      size.width * 0.8386480,
      size.height * 0.9918384,
      size.width * 0.8331250,
      size.height * 0.9936162,
    );
    path_6.cubicTo(
      size.width * 0.8276020,
      size.height * 0.9953737,
      size.width * 0.8219260,
      size.height * 0.9962626,
      size.width * 0.8161097,
      size.height * 0.9962626,
    );
    path_6.cubicTo(
      size.width * 0.8124235,
      size.height * 0.9962626,
      size.width * 0.8090816,
      size.height * 0.9960404,
      size.width * 0.8060714,
      size.height * 0.9955758,
    );
    path_6.cubicTo(
      size.width * 0.8030612,
      size.height * 0.9951111,
      size.width * 0.8001531,
      size.height * 0.9943838,
      size.width * 0.7973469,
      size.height * 0.9933939,
    );
    path_6.cubicTo(
      size.width * 0.7945281,
      size.height * 0.9924040,
      size.width * 0.7917730,
      size.height * 0.9910909,
      size.width * 0.7890561,
      size.height * 0.9894747,
    );
    path_6.cubicTo(
      size.width * 0.7863393,
      size.height * 0.9878586,
      size.width * 0.7834821,
      size.height * 0.9859798,
      size.width * 0.7804719,
      size.height * 0.9838384,
    );
    path_6.lineTo(size.width * 0.7852679, size.height * 0.9635758);
    path_6.cubicTo(
      size.width * 0.7959311,
      size.height * 0.9703232,
      size.width * 0.8061097,
      size.height * 0.9737172,
      size.width * 0.8158036,
      size.height * 0.9737172,
    );
    path_6.cubicTo(
      size.width * 0.8210332,
      size.height * 0.9737172,
      size.width * 0.8254464,
      size.height * 0.9731717,
      size.width * 0.8290306,
      size.height * 0.9721010,
    );
    path_6.cubicTo(
      size.width * 0.8326148,
      size.height * 0.9710303,
      size.width * 0.8357143,
      size.height * 0.9689495,
      size.width * 0.8383418,
      size.height * 0.9658788,
    );
    path_6.cubicTo(
      size.width * 0.8406633,
      size.height * 0.9629697,
      size.width * 0.8418367,
      size.height * 0.9588889,
      size.width * 0.8418367,
      size.height * 0.9536768,
    );
    path_6.cubicTo(
      size.width * 0.8418367,
      size.height * 0.9510707,
      size.width * 0.8415179,
      size.height * 0.9488485,
      size.width * 0.8408929,
      size.height * 0.9469899,
    );
    path_6.cubicTo(
      size.width * 0.8402679,
      size.height * 0.9451515,
      size.width * 0.8394133,
      size.height * 0.9435354,
      size.width * 0.8383546,
      size.height * 0.9421616,
    );
    path_6.cubicTo(
      size.width * 0.8368112,
      size.height * 0.9404848,
      size.width * 0.8349235,
      size.height * 0.9390505,
      size.width * 0.8326913,
      size.height * 0.9378990,
    );
    path_6.cubicTo(
      size.width * 0.8304719,
      size.height * 0.9367475,
      size.width * 0.8280995,
      size.height * 0.9357980,
      size.width * 0.8255867,
      size.height * 0.9350101,
    );
    path_6.lineTo(size.width * 0.8063010, size.height * 0.9297172);
    path_6.cubicTo(
      size.width * 0.8023342,
      size.height * 0.9286465,
      size.width * 0.7987372,
      size.height * 0.9270707,
      size.width * 0.7954974,
      size.height * 0.9249899,
    );
    path_6.cubicTo(
      size.width * 0.7922577,
      size.height * 0.9229091,
      size.width * 0.7895281,
      size.height * 0.9201212,
      size.width * 0.7873087,
      size.height * 0.9165859,
    );
    path_6.cubicTo(
      size.width * 0.7856633,
      size.height * 0.9138182,
      size.width * 0.7843878,
      size.height * 0.9105253,
      size.width * 0.7834694,
      size.height * 0.9066869,
    );
    path_6.cubicTo(
      size.width * 0.7825510,
      size.height * 0.9028485,
      size.width * 0.7820918,
      size.height * 0.8982424,
      size.width * 0.7820918,
      size.height * 0.8928687,
    );
    path_6.lineTo(size.width * 0.7821046, size.height * 0.8928687);
    path_6.close();

    canvas.drawPath(path_6, createStrokePaint());
    canvas.drawPath(path_6, createFillPaint(colors.primaryBlue));

    Path path_7 = Path();
    path_7.moveTo(size.width * 0.9187883, size.height * 0.5481616);
    path_7.cubicTo(
      size.width * 0.9161352,
      size.height * 0.5380606,
      size.width * 0.9123597,
      size.height * 0.5290707,
      size.width * 0.9075000,
      size.height * 0.5213333,
    );
    path_7.cubicTo(
      size.width * 0.9004847,
      size.height * 0.5105657,
      size.width * 0.8917985,
      size.height * 0.5021212,
      size.width * 0.8816964,
      size.height * 0.4962222,
    );
    path_7.cubicTo(
      size.width * 0.8719770,
      size.height * 0.4905455,
      size.width * 0.8619643,
      size.height * 0.4862424,
      size.width * 0.8519260,
      size.height * 0.4834141,
    );
    path_7.lineTo(size.width * 0.8121046, size.height * 0.4720202);
    path_7.cubicTo(
      size.width * 0.8088010,
      size.height * 0.4710303,
      size.width * 0.8051658,
      size.height * 0.4697576,
      size.width * 0.8012883,
      size.height * 0.4682424,
    );
    path_7.cubicTo(
      size.width * 0.7980740,
      size.height * 0.4669697,
      size.width * 0.7952934,
      size.height * 0.4649293,
      size.width * 0.7930357,
      size.height * 0.4621616,
    );
    path_7.lineTo(size.width * 0.7926531, size.height * 0.4617374);
    path_7.cubicTo(
      size.width * 0.7908418,
      size.height * 0.4598990,
      size.width * 0.7894515,
      size.height * 0.4579394,
      size.width * 0.7885332,
      size.height * 0.4558586,
    );
    path_7.cubicTo(
      size.width * 0.7878444,
      size.height * 0.4543232,
      size.width * 0.7875000,
      size.height * 0.4521414,
      size.width * 0.7875000,
      size.height * 0.4493737,
    );
    path_7.cubicTo(
      size.width * 0.7875000,
      size.height * 0.4409091,
      size.width * 0.7896173,
      size.height * 0.4346061,
      size.width * 0.7942219,
      size.height * 0.4294545,
    );
    path_7.cubicTo(
      size.width * 0.7983163,
      size.height * 0.4247273,
      size.width * 0.8036480,
      size.height * 0.4215556,
      size.width * 0.8101020,
      size.height * 0.4200404,
    );
    path_7.cubicTo(
      size.width * 0.8171173,
      size.height * 0.4183838,
      size.width * 0.8246046,
      size.height * 0.4175354,
      size.width * 0.8323852,
      size.height * 0.4175354,
    );
    path_7.cubicTo(
      size.width * 0.8423724,
      size.height * 0.4175354,
      size.width * 0.8525255,
      size.height * 0.4194545,
      size.width * 0.8625638,
      size.height * 0.4232727,
    );
    path_7.cubicTo(
      size.width * 0.8726020,
      size.height * 0.4270909,
      size.width * 0.8831250,
      size.height * 0.4332323,
      size.width * 0.8938520,
      size.height * 0.4415556,
    );
    path_7.lineTo(size.width * 0.8984949, size.height * 0.4451515);
    path_7.lineTo(size.width * 0.9159056, size.height * 0.3868081);
    path_7.lineTo(size.width * 0.9114541, size.height * 0.3832727);
    path_7.cubicTo(
      size.width * 0.8965434,
      size.height * 0.3714141,
      size.width * 0.8823469,
      size.height * 0.3630909,
      size.width * 0.8692602,
      size.height * 0.3585455,
    );
    path_7.cubicTo(
      size.width * 0.8562117,
      size.height * 0.3540000,
      size.width * 0.8431505,
      size.height * 0.3516970,
      size.width * 0.8304337,
      size.height * 0.3516970,
    );
    path_7.cubicTo(
      size.width * 0.8177168,
      size.height * 0.3516970,
      size.width * 0.8055995,
      size.height * 0.3538586,
      size.width * 0.7945918,
      size.height * 0.3581414,
    );
    path_7.cubicTo(
      size.width * 0.7833163,
      size.height * 0.3625253,
      size.width * 0.7735714,
      size.height * 0.3695960,
      size.width * 0.7656505,
      size.height * 0.3791515,
    );
    path_7.cubicTo(
      size.width * 0.7589923,
      size.height * 0.3867071,
      size.width * 0.7535587,
      size.height * 0.3963636,
      size.width * 0.7495281,
      size.height * 0.4078384,
    );
    path_7.cubicTo(
      size.width * 0.7454082,
      size.height * 0.4195152,
      size.width * 0.7433291,
      size.height * 0.4334747,
      size.width * 0.7433291,
      size.height * 0.4492929,
    );
    path_7.cubicTo(
      size.width * 0.7433291,
      size.height * 0.4623030,
      size.width * 0.7444770,
      size.height * 0.4737172,
      size.width * 0.7467474,
      size.height * 0.4832121,
    );
    path_7.cubicTo(
      size.width * 0.7490434,
      size.height * 0.4928081,
      size.width * 0.7523087,
      size.height * 0.5011919,
      size.width * 0.7564413,
      size.height * 0.5081414,
    );
    path_7.lineTo(size.width * 0.7565434, size.height * 0.5083030);
    path_7.cubicTo(
      size.width * 0.7620026,
      size.height * 0.5169697,
      size.width * 0.7687755,
      size.height * 0.5239394,
      size.width * 0.7766582,
      size.height * 0.5289697,
    );
    path_7.cubicTo(
      size.width * 0.7842602,
      size.height * 0.5338384,
      size.width * 0.7927806,
      size.height * 0.5375556,
      size.width * 0.8019770,
      size.height * 0.5400404,
    );
    path_7.lineTo(size.width * 0.8452296, size.height * 0.5519192);
    path_7.cubicTo(
      size.width * 0.8506760,
      size.height * 0.5535960,
      size.width * 0.8558418,
      size.height * 0.5556768,
      size.width * 0.8605867,
      size.height * 0.5581414,
    );
    path_7.cubicTo(
      size.width * 0.8650000,
      size.height * 0.5604242,
      size.width * 0.8687755,
      size.height * 0.5632323,
      size.width * 0.8718112,
      size.height * 0.5665051,
    );
    path_7.cubicTo(
      size.width * 0.8736224,
      size.height * 0.5689091,
      size.width * 0.8750255,
      size.height * 0.5716162,
      size.width * 0.8760969,
      size.height * 0.5747475,
    );
    path_7.cubicTo(
      size.width * 0.8770918,
      size.height * 0.5776970,
      size.width * 0.8776020,
      size.height * 0.5814545,
      size.width * 0.8776020,
      size.height * 0.5859192,
    );
    path_7.cubicTo(
      size.width * 0.8776020,
      size.height * 0.5950909,
      size.width * 0.8756888,
      size.height * 0.6019596,
      size.width * 0.8717602,
      size.height * 0.6069293,
    );
    path_7.cubicTo(
      size.width * 0.8665434,
      size.height * 0.6130303,
      size.width * 0.8602296,
      size.height * 0.6172121,
      size.width * 0.8530102,
      size.height * 0.6193737,
    );
    path_7.cubicTo(
      size.width * 0.8453061,
      size.height * 0.6216768,
      size.width * 0.8356250,
      size.height * 0.6228485,
      size.width * 0.8242219,
      size.height * 0.6228485,
    );
    path_7.cubicTo(
      size.width * 0.8031888,
      size.height * 0.6228485,
      size.width * 0.7807398,
      size.height * 0.6153737,
      size.width * 0.7575000,
      size.height * 0.6006667,
    );
    path_7.lineTo(size.width * 0.7526531, size.height * 0.5975960);
    path_7.lineTo(size.width * 0.7383673, size.height * 0.6579596);
    path_7.lineTo(size.width * 0.7427168, size.height * 0.6610707);
    path_7.cubicTo(
      size.width * 0.7494770,
      size.height * 0.6659192,
      size.width * 0.7560587,
      size.height * 0.6702424,
      size.width * 0.7623087,
      size.height * 0.6739596,
    );
    path_7.cubicTo(
      size.width * 0.7685969,
      size.height * 0.6776970,
      size.width * 0.7750893,
      size.height * 0.6807677,
      size.width * 0.7816071,
      size.height * 0.6830707,
    );
    path_7.cubicTo(
      size.width * 0.7881122,
      size.height * 0.6853737,
      size.width * 0.7949235,
      size.height * 0.6870909,
      size.width * 0.8018367,
      size.height * 0.6881414,
    );
    path_7.cubicTo(
      size.width * 0.8087117,
      size.height * 0.6891919,
      size.width * 0.8164668,
      size.height * 0.6897374,
      size.width * 0.8248724,
      size.height * 0.6897374,
    );
    path_7.cubicTo(
      size.width * 0.8382143,
      size.height * 0.6897374,
      size.width * 0.8514158,
      size.height * 0.6876768,
      size.width * 0.8641071,
      size.height * 0.6836162,
    );
    path_7.cubicTo(
      size.width * 0.8771429,
      size.height * 0.6794343,
      size.width * 0.8884949,
      size.height * 0.6721212,
      size.width * 0.8977423,
      size.height * 0.6619192,
    );
    path_7.cubicTo(
      size.width * 0.9052041,
      size.height * 0.6539798,
      size.width * 0.9112883,
      size.height * 0.6434545,
      size.width * 0.9158291,
      size.height * 0.6306667,
    );
    path_7.cubicTo(
      size.width * 0.9204209,
      size.height * 0.6177374,
      size.width * 0.9227551,
      size.height * 0.6021010,
      size.width * 0.9227551,
      size.height * 0.5841818,
    );
    path_7.cubicTo(
      size.width * 0.9227551,
      size.height * 0.5704040,
      size.width * 0.9214158,
      size.height * 0.5582828,
      size.width * 0.9187755,
      size.height * 0.5481616,
    );
    path_7.lineTo(size.width * 0.9187883, size.height * 0.5481616);
    path_7.close();

    canvas.drawPath(path_7, createStrokePaint());
    canvas.drawPath(path_7, createFillPaint(colors.darkBlue));

    Path path_8 = Path();
    path_8.moveTo(size.width * 0.9190434, size.height * 0.7232323);
    path_8.lineTo(size.width * 0.1989796, size.height * 0.7232323);
    path_8.lineTo(size.width * 0.1989796, size.height * 0.7372121);
    path_8.lineTo(size.width * 0.9190434, size.height * 0.7372121);
    path_8.lineTo(size.width * 0.9190434, size.height * 0.7232323);
    path_8.close();

    Paint paint8Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = colors.strokeColor;
    canvas.drawPath(path_8, paint8Stroke);
    canvas.drawPath(path_8, createFillPaint(colors.primaryBlue));

    Path path_9 = Path();
    path_9.moveTo(size.width * 0.7281760, size.height * 0.4410909);
    path_9.cubicTo(
      size.width * 0.7250383,
      size.height * 0.4284242,
      size.width * 0.7207526,
      size.height * 0.4165859,
      size.width * 0.7154082,
      size.height * 0.4058990,
    );
    path_9.lineTo(size.width * 0.7153061, size.height * 0.4056970);
    path_9.cubicTo(
      size.width * 0.7078189,
      size.height * 0.3916162,
      size.width * 0.6986224,
      size.height * 0.3805455,
      size.width * 0.6879974,
      size.height * 0.3727677,
    );
    path_9.cubicTo(
      size.width * 0.6773724,
      size.height * 0.3650101,
      size.width * 0.6657270,
      size.height * 0.3610707,
      size.width * 0.6534056,
      size.height * 0.3610707,
    );
    path_9.lineTo(size.width * 0.5525893, size.height * 0.3610707);
    path_9.lineTo(size.width * 0.5525893, size.height * 0.4299596);
    path_9.lineTo(size.width * 0.6522959, size.height * 0.4299596);
    path_9.cubicTo(
      size.width * 0.6577934,
      size.height * 0.4299596,
      size.width * 0.6627934,
      size.height * 0.4315354,
      size.width * 0.6671556,
      size.height * 0.4346263,
    );
    path_9.cubicTo(
      size.width * 0.6715306,
      size.height * 0.4377172,
      size.width * 0.6750893,
      size.height * 0.4419394,
      size.width * 0.6780612,
      size.height * 0.4475152,
    );
    path_9.lineTo(size.width * 0.6782653, size.height * 0.4478788);
    path_9.cubicTo(
      size.width * 0.6838393,
      size.height * 0.4572929,
      size.width * 0.6865434,
      size.height * 0.4692121,
      size.width * 0.6865434,
      size.height * 0.4842626,
    );
    path_9.cubicTo(
      size.width * 0.6865434,
      size.height * 0.4900000,
      size.width * 0.6856888,
      size.height * 0.4963030,
      size.width * 0.6840051,
      size.height * 0.5029697,
    );
    path_9.cubicTo(
      size.width * 0.6822449,
      size.height * 0.5099394,
      size.width * 0.6801786,
      size.height * 0.5161212,
      size.width * 0.6778827,
      size.height * 0.5213535,
    );
    path_9.cubicTo(
      size.width * 0.6753954,
      size.height * 0.5260404,
      size.width * 0.6720918,
      size.height * 0.5299394,
      size.width * 0.6680485,
      size.height * 0.5329293,
    );
    path_9.cubicTo(
      size.width * 0.6638520,
      size.height * 0.5360202,
      size.width * 0.6595536,
      size.height * 0.5375354,
      size.width * 0.6549107,
      size.height * 0.5375354,
    );
    path_9.lineTo(size.width * 0.5996811, size.height * 0.5375354);
    path_9.lineTo(size.width * 0.5996811, size.height * 0.4676768);
    path_9.lineTo(size.width * 0.5525893, size.height * 0.4676768);
    path_9.lineTo(size.width * 0.5525893, size.height * 0.6897374);
    path_9.lineTo(size.width * 0.5996811, size.height * 0.6897374);
    path_9.lineTo(size.width * 0.5996811, size.height * 0.6053939);
    path_9.lineTo(size.width * 0.6534056, size.height * 0.6053939);
    path_9.cubicTo(
      size.width * 0.6643240,
      size.height * 0.6053939,
      size.width * 0.6747194,
      size.height * 0.6023030,
      size.width * 0.6842985,
      size.height * 0.5962020,
    );
    path_9.cubicTo(
      size.width * 0.6938393,
      size.height * 0.5901212,
      size.width * 0.7024745,
      size.height * 0.5814141,
      size.width * 0.7099362,
      size.height * 0.5703434,
    );
    path_9.lineTo(size.width * 0.7100638, size.height * 0.5701414);
    path_9.cubicTo(
      size.width * 0.7168367,
      size.height * 0.5594141,
      size.width * 0.7223980,
      size.height * 0.5465859,
      size.width * 0.7265816,
      size.height * 0.5320404,
    );
    path_9.cubicTo(
      size.width * 0.7308291,
      size.height * 0.5172929,
      size.width * 0.7329847,
      size.height * 0.5011313,
      size.width * 0.7329847,
      size.height * 0.4840202,
    );
    path_9.cubicTo(
      size.width * 0.7329847,
      size.height * 0.4684646,
      size.width * 0.7313648,
      size.height * 0.4540202,
      size.width * 0.7281760,
      size.height * 0.4411111,
    );
    path_9.lineTo(size.width * 0.7281760, size.height * 0.4410909);
    path_9.close();

    canvas.drawPath(path_9, createStrokePaint());
    canvas.drawPath(path_9, createFillPaint(colors.gradientStart));

    // Path 10 - элемент 'A' с градиентом
    Path path_10 = Path();
    path_10.moveTo(size.width * 0.4368878, size.height * 0.3630707);
    path_10.lineTo(size.width * 0.3926658, size.height * 0.3630707);
    path_10.lineTo(size.width * 0.3012372, size.height * 0.6897172);
    path_10.lineTo(size.width * 0.3493112, size.height * 0.6897172);
    path_10.lineTo(size.width * 0.3653189, size.height * 0.6327879);
    path_10.lineTo(size.width * 0.3655740, size.height * 0.6327879);
    path_10.lineTo(size.width * 0.3829464, size.height * 0.5669495);
    path_10.lineTo(size.width * 0.3828954, size.height * 0.5669495);
    path_10.lineTo(size.width * 0.4139923, size.height * 0.4415960);
    path_10.lineTo(size.width * 0.4459311, size.height * 0.5669495);
    path_10.lineTo(size.width * 0.4105995, size.height * 0.5669495);
    path_10.lineTo(size.width * 0.3932143, size.height * 0.6327879);
    path_10.lineTo(size.width * 0.4632781, size.height * 0.6327879);
    path_10.lineTo(size.width * 0.4796173, size.height * 0.6897172);
    path_10.lineTo(size.width * 0.5283163, size.height * 0.6897172);
    path_10.lineTo(size.width * 0.4368878, size.height * 0.3630707);
    path_10.close();

    canvas.drawPath(path_10, createStrokePaint());
    canvas.drawPath(path_10, createFillPaint(colors.gradientStart));

    Path path_11 = Path();
    path_11.moveTo(size.width * 0.1912755, size.height * 0.6074949);
    path_11.lineTo(size.width * 0.2153189, size.height * 0.6883232);
    path_11.lineTo(size.width * 0.2665944, size.height * 0.6883232);
    path_11.lineTo(size.width * 0.4732015, size.height * 0.002020202);
    path_11.lineTo(size.width * 0.4511352, size.height * 0.002020202);
    path_11.cubicTo(
      size.width * 0.4437372,
      size.height * 0.002020202,
      size.width * 0.4363520,
      size.height * 0.002727273,
      size.width * 0.4290051,
      size.height * 0.004121212,
    );
    path_11.cubicTo(
      size.width * 0.4177296,
      size.height * 0.006282828,
      size.width * 0.4021556,
      size.height * 0.01022222,
      size.width * 0.3942219,
      size.height * 0.01650505,
    );
    path_11.cubicTo(
      size.width * 0.3809056,
      size.height * 0.02705051,
      size.width * 0.3673724,
      size.height * 0.04301010,
      size.width * 0.3589923,
      size.height * 0.06494949,
    );
    path_11.cubicTo(
      size.width * 0.3506122,
      size.height * 0.08688889,
      size.width * 0.1912755,
      size.height * 0.6074747,
      size.width * 0.1912755,
      size.height * 0.6074747,
    );
    path_11.lineTo(size.width * 0.1912755, size.height * 0.6074949);
    path_11.close();

    Paint paint11Fill = Paint()..style = PaintingStyle.fill;
    paint11Fill.shader = ui.Gradient.linear(
      Offset(size.width * 0.2956378, size.height * 0.4298384),
      Offset(size.width * 0.5121556, size.height * -24.44444),
      [
        colors.lightBlueStart,
        Color.lerp(colors.lightBlueStart, colors.lightBlueEnd, 0.29)!,
        Color.lerp(colors.lightBlueStart, colors.lightBlueEnd, 0.5)!,
        Color.lerp(colors.lightBlueStart, colors.lightBlueEnd, 0.68)!,
        colors.lightBlueEnd,
      ],
      [0.1, 0.29, 0.5, 0.68, 0.82],
    );
    canvas.drawPath(path_11, paint11Fill);

    // Path 12 - обводка элемента
    Path path_12 = Path();
    path_12.moveTo(size.width * 0.2673980, size.height * 0.6903434);
    path_12.lineTo(size.width * 0.2145026, size.height * 0.6903434);
    path_12.lineTo(size.width * 0.1898469, size.height * 0.6074747);
    path_12.lineTo(size.width * 0.1901148, size.height * 0.6066061);
    path_12.cubicTo(
      size.width * 0.1966199,
      size.height * 0.5853535,
      size.width * 0.3495663,
      size.height * 0.08569737,
      size.width * 0.3578827,
      size.height * 0.06389939,
    );
    path_12.cubicTo(
      size.width * 0.3673342,
      size.height * 0.03913172,
      size.width * 0.3825383,
      size.height * 0.02347515,
      size.width * 0.3936352,
      size.height * 0.01468733,
    );
    path_12.cubicTo(
      size.width * 0.4016837,
      size.height * 0.008303495,
      size.width * 0.4172194,
      size.height * 0.004323697,
      size.width * 0.4288393,
      size.height * 0.002101475,
    );
    path_12.cubicTo(
      size.width * 0.4361862,
      size.height * 0.0007075434,
      size.width * 0.4436862,
      size.height * -0.00001972853,
      size.width * 0.4511224,
      size.height * -0.00001972853,
    );
    path_12.lineTo(size.width * 0.4752041, size.height * -0.00001972853);
    path_12.lineTo(size.width * 0.4743367, size.height * 0.002869152);
    path_12.lineTo(size.width * 0.2673980, size.height * 0.6903232);
    path_12.lineTo(size.width * 0.2673980, size.height * 0.6903434);
    path_12.close();
    path_12.moveTo(size.width * 0.2161224, size.height * 0.6863030);
    path_12.lineTo(size.width * 0.2657908, size.height * 0.6863030);
    path_12.lineTo(size.width * 0.4711735, size.height * 0.004040869);
    path_12.lineTo(size.width * 0.4511352, size.height * 0.004040869);
    path_12.cubicTo(
      size.width * 0.4438010,
      size.height * 0.004040869,
      size.width * 0.4364158,
      size.height * 0.004747939,
      size.width * 0.4291582,
      size.height * 0.006121677,
    );
    path_12.cubicTo(
      size.width * 0.4177423,
      size.height * 0.008303495,
      size.width * 0.4025128,
      size.height * 0.01218230,
      size.width * 0.3947832,
      size.height * 0.01830352,
    );
    path_12.cubicTo(
      size.width * 0.3839923,
      size.height * 0.02684889,
      size.width * 0.3692092,
      size.height * 0.04206101,
      size.width * 0.3600765,
      size.height * 0.06600040,
    );
    path_12.cubicTo(
      size.width * 0.3519770,
      size.height * 0.08719232,
      size.width * 0.2000638,
      size.height * 0.5833939,
      size.width * 0.1926913,
      size.height * 0.6074949,
    );
    path_12.lineTo(size.width * 0.2161352, size.height * 0.6863030);
    path_12.lineTo(size.width * 0.2161224, size.height * 0.6863030);
    path_12.close();

    canvas.drawPath(path_12, createFillPaint(colors.strokeColor));

    Path path_13 = Path();
    path_13.moveTo(size.width * 0.1818367, size.height * 0.5790101);
    path_13.lineTo(size.width * 0.002053559, size.height * 0.002020202);
    path_13.lineTo(size.width * 0.02133929, size.height * 0.002020202);
    path_13.cubicTo(
      size.width * 0.03765306,
      size.height * 0.002020202,
      size.width * 0.05392857,
      size.height * 0.004929293,
      size.width * 0.06974490,
      size.height * 0.01123232,
    );
    path_13.cubicTo(
      size.width * 0.07808673,
      size.height * 0.01454545,
      size.width * 0.08600765,
      size.height * 0.01870707,
      size.width * 0.09047194,
      size.height * 0.02361616,
    );
    path_13.cubicTo(
      size.width * 0.1029719,
      size.height * 0.03737374,
      size.width * 0.1127041,
      size.height * 0.04672727,
      size.width * 0.1269515,
      size.height * 0.09074747,
    );
    path_13.cubicTo(
      size.width * 0.1411990,
      size.height * 0.1347677,
      size.width * 0.2321684,
      size.height * 0.4207879,
      size.width * 0.2321684,
      size.height * 0.4207879,
    );
    path_13.lineTo(size.width * 0.1818367, size.height * 0.5790101);
    path_13.close();

    canvas.drawPath(path_13, createStrokePaint());
    Paint paint13Fill = Paint()..style = PaintingStyle.fill;
    paint13Fill.shader = ui.Gradient.linear(
      Offset(size.width * 0.1802934, size.height * 0.4124040),
      Offset(size.width * 0.01882653, size.height * -7.109091),
      [colors.lightBlueStart, colors.gradientEnd],
      [0.04, 0.78],
    );
    canvas.drawPath(path_13, paint13Fill);

    // Остальные геометрические элементы с градиентами
    // Path 14 - левый треугольник
    Path path_14 = Path();
    path_14.moveTo(size.width * 0.4503954, size.height * 0.1852125);
    path_14.lineTo(size.width * 0.4109439, size.height * 0.3186061);
    path_14.lineTo(size.width * 0.6017857, size.height * 0.3186061);
    path_14.lineTo(size.width * 0.7473087, size.height * 0.1852125);
    path_14.lineTo(size.width * 0.4503954, size.height * 0.1852125);
    path_14.close();

    Paint paint14Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.005102041
      ..color = colors.strokeColor;
    canvas.drawPath(path_14, paint14Stroke);

    Paint paint14Fill = Paint()..style = PaintingStyle.fill;
    paint14Fill.shader = ui.Gradient.linear(
      Offset(size.width * 0.4109439, size.height * 0.2519192),
      Offset(size.width * 0.7473087, size.height * 0.2519192),
      [colors.mediumBlueStart, colors.mediumBlueEnd],
      [0.1, 0.93],
    );
    canvas.drawPath(path_14, paint14Fill);

    Path path_15 = Path();
    path_15.moveTo(size.width * 0.7473087, size.height * 0.1852125);
    path_15.lineTo(size.width * 0.6017857, size.height * 0.3186061);
    path_15.lineTo(size.width * 0.9313776, size.height * 0.3186061);
    path_15.lineTo(size.width * 0.9936990, size.height * 0.1852125);
    path_15.lineTo(size.width * 0.7473087, size.height * 0.1852125);
    path_15.close();

    Paint paint15Stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.005102041
      ..color = colors.strokeColor;
    canvas.drawPath(path_15, paint15Stroke);

    Paint paint15Fill = Paint()..style = PaintingStyle.fill;
    paint15Fill.shader = ui.Gradient.linear(
      Offset(size.width * 0.6017857, size.height * 0.2519192),
      Offset(size.width * 0.9607781, size.height * 0.2519192),
      [
        Color.lerp(colors.lightBlueStart, colors.lightBlueEnd, 0.3)!,
        colors.gradientEnd,
      ],
      [0.1, 0.93],
    );
    canvas.drawPath(path_15, paint15Fill);

    canvas.drawPath(path_14, paint14Fill);
    canvas.drawPath(path_15, paint15Fill);

    Path path_18 = Path();
    path_18.moveTo(size.width * 0.1926913, size.height * 0.6074949);
    path_18.lineTo(size.width * 0.2922194, size.height * 0.2834545);
    path_18.lineTo(size.width * 0.2922194, size.height * 0.5985253);
    path_18.lineTo(size.width * 0.2657908, size.height * 0.6863030);
    path_18.lineTo(size.width * 0.2161224, size.height * 0.6863030);
    path_18.lineTo(size.width * 0.1926913, size.height * 0.6074949);
    path_18.close();

    canvas.drawPath(path_18, createFillPaint(colors.primaryBlue));

    Path path_19 = Path();
    path_19.moveTo(size.width * 0.1898597, size.height * 0.2935354);
    path_19.lineTo(size.width * 0.1898597, size.height * 0.5491515);
    path_19.lineTo(size.width * 0.2307908, size.height * 0.4201010);
    path_19.lineTo(size.width * 0.1898597, size.height * 0.2935354);
    path_19.close();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is _VapsLogoPainter) {
      return colors != oldDelegate.colors ||
          strokeWidth != oldDelegate.strokeWidth;
    }
    return true;
  }
}
