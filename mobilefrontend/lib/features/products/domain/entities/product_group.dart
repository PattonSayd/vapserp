class ProductGroup {
  final String id;
  final String name;

  const ProductGroup({
    required this.id,
    required this.name,
  });

  @override
  String toString() => 'ProductGroup(id: $id, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProductGroup && other.id == id && other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
