import 'package:flutter/material.dart';

class AppStyle {
  AppStyle._();

  static final noSideRoundedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide.none,
  );

  static filledRoundedDecoration(Color color) => InputDecoration(
    border: noSideRoundedBorder,
    enabledBorder: noSideRoundedBorder,
    focusedBorder: noSideRoundedBorder,
    errorBorder: noSideRoundedBorder,
    disabledBorder: noSideRoundedBorder,
    focusedErrorBorder: noSideRoundedBorder,
    filled: true,
    fillColor: color,
  );
}
