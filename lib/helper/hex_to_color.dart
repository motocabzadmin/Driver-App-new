import 'dart:ui';

Color hexToColor(String hex) {
  // Remove the '#' character if it exists
  hex = hex.replaceAll('#', '');
  
  // Add the alpha channel if not provided (defaults to fully opaque)
  if (hex.length == 6) {
    hex = 'FF$hex';
  }

  // Convert the hex string to an integer and create the Color
  return Color(int.parse(hex, radix: 16));
}