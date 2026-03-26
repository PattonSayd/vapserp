/// Create a Color from a hex color string of format #RRGGBB or #AARRGGBB.
int? convertHexColorToInt(String hexColor) {
  String hex = hexColor.toUpperCase().replaceAll('#', '');
  if (hex.length == 6) {
    // Add alpha channel if it's missing
    hex = 'FF$hex';
  }
  return int.tryParse(hex, radix: 16);
}
