import 'package:flutter/material.dart';

/// Predefined category colors for habits
class CategoryColors {
  static const List<Color> predefinedColors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.purple,
    Colors.orange,
    Colors.teal,
    Colors.pink,
    Colors.indigo,
    Colors.amber,
    Colors.cyan,
  ];

  /// Convert Color to integer for storage
  static int colorToInt(Color color) => color.value;

  /// Convert stored integer back to Color
  static Color intToColor(int value) => Color(value);

  /// Get a predefined color by index
  static Color getColorByIndex(int index) {
    return predefinedColors[index % predefinedColors.length];
  }
}
