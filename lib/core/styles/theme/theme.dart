import 'package:flutter/material.dart';
import 'light_theme.dart';
import 'dark_theme.dart';

class AppTheme {
  // الحصول على الثيم المناسب حسب الوضع
  static ThemeData getTheme(bool isDarkMode) {
    return isDarkMode ? DarkTheme.theme : LightTheme.theme;
  }

  // الحصول على الثيم الفاتح
  static ThemeData get light => LightTheme.theme;

  // الحصول على الثيم الداكن
  static ThemeData get dark => DarkTheme.theme;

  // التحقق من الوضع الحالي
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  // الحصول على الثيم الحالي
  static ThemeData currentTheme(BuildContext context) {
    return Theme.of(context);
  }
}
