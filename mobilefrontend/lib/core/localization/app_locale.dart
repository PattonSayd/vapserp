import 'package:flutter/material.dart';

enum AppLocale {
  en('en', '🇬🇧', 'Roboto'),
  ru('ru', '🇷🇺', 'Roboto'),
  az('az', '🇦🇿', 'Roboto'),
  tr('tr', '🇹🇷', 'Roboto');

  const AppLocale(this.code, this.flag, this.fontFamily);

  final String code;
  final String flag;
  final String fontFamily;

  String getLanguageName(BuildContext context) {
    return switch (this) {
      AppLocale.en => 'English',
      AppLocale.ru => 'Русский',
      AppLocale.az => 'Azərbaycanca',
      AppLocale.tr => 'Türkçe',
    };
  }

  static AppLocale fromCode(String code) =>
      AppLocale.values.firstWhere((e) => e.code == code);
}
