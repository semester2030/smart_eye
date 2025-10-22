import 'package:flutter/material.dart';
import 'theme/light_theme.dart';
import 'theme/dark_theme.dart';

class AppTheme {
  static ThemeData light = LightTheme.theme;
  static ThemeData dark = DarkTheme.theme;

  static ThemeData getTheme(bool isDarkMode) {
    return isDarkMode ? dark : light;
  }

  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Curve defaultAnimationCurve = Curves.easeInOut;
}
