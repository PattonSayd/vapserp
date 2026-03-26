class Nullable<T> {
  final T? value;
  const Nullable(this.value);

  @override
  String toString() => 'Nullable(value: $value)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Nullable<T> && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
}
