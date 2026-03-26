class ColorRequest {
  final String name;
  final String hexCode;

  const ColorRequest({
    required this.name,
    required this.hexCode,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'hexCode': hexCode,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ColorRequest &&
        other.name == name &&
        other.hexCode == hexCode;
  }

  @override
  int get hashCode => name.hashCode ^ hexCode.hashCode;

  @override
  String toString() => 'ColorRequest(name: $name, hexCode: $hexCode)';
}
