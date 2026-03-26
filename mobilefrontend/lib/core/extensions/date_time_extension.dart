import 'package:intl/intl.dart';

extension DateTimeUiFormat on DateTime {
  /// Возвращает дату в формате: 23.09.2025
  String toUiDate() => DateFormat('dd.MM.yyyy').format(this);
  //TODO
  String toParce() => DateFormat('yyyy-MM-dd').format(DateTime.now());

  /// Возвращает время в формате: 13:45
  String toUiTime() => DateFormat('HH:mm').format(this);

  /// Возвращает дату и время в формате: 23.09.2025 13:45
  String toUiDateTime() => DateFormat('dd.MM.yyyy HH:mm').format(this);
}
