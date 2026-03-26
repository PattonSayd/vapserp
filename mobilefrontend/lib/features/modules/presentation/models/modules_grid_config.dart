class ModulesGridConfig {
  final double maxWidth;
  final double maxHeight;
  final int? crossAxisCount;
  final double? maxCrossAxisExtent;
  final double spacing;
  final double? childAspectRatio;

  const ModulesGridConfig({
    required this.maxWidth,
    required this.maxHeight,
    required this.spacing,
    this.crossAxisCount,
    this.maxCrossAxisExtent,
    this.childAspectRatio,
  });

  bool get isCompact => crossAxisCount != null;
}
