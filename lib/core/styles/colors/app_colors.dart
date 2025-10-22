import 'package:flutter/material.dart';

class AppColors {
  // الألوان الأساسية - مطابقة للوقو SMART EYE
  static const Color primary = Color(0xFF5D9CEC); // لون اللوقو الأزرق
  static const Color secondary = Color(0xFF4A89DC); // أزرق غامق
  static const Color error = Color(0xFFB00020);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF5D9CEC); // لون اللوقو

  // ألوان السطح
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF121212);

  // ألوان النص
  static const Color text = Color(0xFF000000);
  static const Color textLight = Color(0xFF000000);
  static const Color textDark = Color(0xFFFFFFFF);

  // ألوان الخلفية
  static const Color background = Color(0xFFF5F5F5);
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color backgroundDark = Color(0xFF1E1E1E);

  // ألوان الفاصل
  static const Color divider = Color(0xFFE0E0E0);
  static const Color dividerLight = Color(0x1F000000);
  static const Color dividerDark = Color(0x1FFFFFFF);

  // ألوان الظل
  static const Color shadow = Color(0x1F000000);

  // ألوان إضافية
  static const Color overlay = Color(0x52000000);
  static const Color disabled = Color(0xFF9E9E9E);
  static const Color hint = Color(0xFF9E9E9E);
  static const Color border = Color(0xFFE0E0E0);

  // ألوان الخلفية والسطوح
  static const Color card = Color(0xFFFFFFFF);

  // ألوان خاصة بالمراقبة
  static const Color monitoringActive = Color(0xFF00C853);
  static const Color monitoringInactive = Color(0xFFBDBDBD);
  static const Color monitoringAlert = Color(0xFFFF1744);

  // ألوان خاصة بالتحليل
  static const Color analysisPositive = Color(0xFF00E676);
  static const Color analysisNegative = Color(0xFFFF5252);
  static const Color analysisNeutral = Color(0xFF9E9E9E);

  // ألوان النصوص
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);

  // ألوان إضافية
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static MaterialColor grey = Colors.grey;

  // ألوان التفاعل
  static Color get rippleLight => Colors.black.withAlpha(20);
  static Color get rippleDark => Colors.white.withAlpha(20);

  // ألوان الظل الديناميكية
  static Color get shadowLight => Colors.black.withAlpha(20);
  static Color get shadowDark => Colors.black.withAlpha(30);
} 
