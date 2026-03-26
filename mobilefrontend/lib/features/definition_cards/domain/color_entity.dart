class ColorEntity {
  final String id;
  final String name;
  final String? hexCode;

  const ColorEntity({
    required this.id,
    required this.name,
    this.hexCode,
  });

  @override
  String toString() => 'ColorsEntity(id: $id, name: $name, hexCode: $hexCode)';

  bool get hasHexCode => hexCode != null && hexCode?.isNotEmpty == true;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ColorEntity &&
        other.id == id &&
        other.name == name &&
        other.hexCode == hexCode;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ hexCode.hashCode;
}
