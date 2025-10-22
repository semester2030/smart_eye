import 'package:flutter/material.dart';

/// Context extensions for easier access to common properties
/// امتدادات Context لسهولة الوصول للخصائص الشائعة
extension ContextExtensions on BuildContext {
  /// Get MediaQuery size
  /// الحصول على حجم الشاشة
  Size get screenSize => MediaQuery.of(this).size;
  
  /// Get screen width
  /// الحصول على عرض الشاشة
  double get screenWidth => screenSize.width;
  
  /// Get screen height
  /// الحصول على ارتفاع الشاشة
  double get screenHeight => screenSize.height;
  
  /// Get Theme
  /// الحصول على الثيم
  ThemeData get theme => Theme.of(this);
  
  /// Get TextTheme
  /// الحصول على نصوص الثيم
  TextTheme get textTheme => theme.textTheme;
  
  /// Get ColorScheme
  /// الحصول على نظام الألوان
  ColorScheme get colorScheme => theme.colorScheme;
  
  /// Show SnackBar
  /// عرض رسالة SnackBar
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? colorScheme.error : null,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
  
  /// Show Loading Dialog
  /// عرض مربع حوار التحميل
  void showLoadingDialog() {
    showDialog(
      context: this,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }
  
  /// Hide Loading Dialog
  /// إخفاء مربع حوار التحميل
  void hideLoadingDialog() {
    Navigator.of(this, rootNavigator: true).pop();
  }
}

