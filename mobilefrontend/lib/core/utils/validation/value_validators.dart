class ValueValidators {
  static bool checkPattern({required String pattern, required String value}) {
    final regularCheck = RegExp(pattern);
    return regularCheck.hasMatch(value);
  }
}
