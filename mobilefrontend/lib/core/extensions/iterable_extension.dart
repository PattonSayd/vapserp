extension JoinX on Iterable<Object?> {
  /// Преобразует все элементы в строку и соединяет через [separator], пропуская null.
  String joinSeparator([String separator = ' • ']) {
    return where((e) => e != null).map((e) => e.toString()).join(separator);
  }
}

extension WhereNotNull<E> on Iterable<E?> {
  List<E> whereNotNull() => whereType<E>().toList();
}
