import 'dart:math';

extension NumFormatting on num {
  /// Обрезает (truncate) до [fractionDigits], НЕ округляет.
  /// Если число целое — вернет без дробной части.
  String toFixedOrInt([int fractionDigits = 2]) {
    if (this % 1 == 0) return toInt().toString();

    final mod = pow(10, fractionDigits);
    final truncated = (this * mod).truncate() / mod;

    return truncated.toStringAsFixed(fractionDigits);
  }

  /// Обрезает всегда ВНИЗ (floor) до [fractionDigits].
  /// Лучше для денег, если нужно "не переплатить" (особенно при отрицательных)
  String toFixedOrIntFloor([int fractionDigits = 2]) {
    if (this % 1 == 0) return toInt().toString();

    final mod = pow(10, fractionDigits);
    final floored = (this * mod).floor() / mod;

    return floored.toStringAsFixed(fractionDigits);
  }

  num doubleOrInt() {
    if (this % 1 == 0) return toInt();
    return toDouble();
  }
}
