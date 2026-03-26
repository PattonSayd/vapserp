import 'package:flutter/material.dart';

enum Operators {
  addition(0),
  subtraction(1),
  multiplication(2),
  division(3);

  final int code;

  const Operators(this.code);

  static Operators fromCode(int code) => Operators.values.firstWhere(
    (e) => e.code == code,
    orElse: () =>
        throw ArgumentError.value('unsupported unit code', code.toString()),
  );

  // Localize the enum value
  String localize(BuildContext context) {
    return switch (this) {
      Operators.addition => 'Addition',
      Operators.subtraction => 'Subtraction',
      Operators.multiplication => 'Multiplication',
      Operators.division => 'Division',
    };
  }
}
