class ProductShort {
  final String id;
  final String name;
  final String code;

  const ProductShort({
    required this.id,
    required this.name,
    required this.code,
  });

  static String get nameKey => 'name';
  static String get codeKey => 'code';

  @override
  String toString() => 'Product(id: $id, name: $name, code: $code)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProductShort &&
        other.id == id &&
        other.name == name &&
        other.code == code;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ code.hashCode;
}
