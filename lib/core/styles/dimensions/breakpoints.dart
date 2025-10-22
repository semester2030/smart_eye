import 'package:flutter/material.dart';

class AppBreakpoints {
  // نقاط التوقف الأساسية
  static const double xs = 0;
  static const double sm = 600;
  static const double md = 960;
  static const double lg = 1280;
  static const double xl = 1920;

  // دوال مساعدة للتحقق من حجم الشاشة
  static bool isXs(BuildContext context) => MediaQuery.of(context).size.width < sm;
  static bool isSm(BuildContext context) => MediaQuery.of(context).size.width >= sm && MediaQuery.of(context).size.width < md;
  static bool isMd(BuildContext context) => MediaQuery.of(context).size.width >= md && MediaQuery.of(context).size.width < lg;
  static bool isLg(BuildContext context) => MediaQuery.of(context).size.width >= lg && MediaQuery.of(context).size.width < xl;
  static bool isXl(BuildContext context) => MediaQuery.of(context).size.width >= xl;

  // دوال مساعدة للتحقق من نطاق الشاشة
  static bool isSmDown(BuildContext context) => MediaQuery.of(context).size.width < md;
  static bool isSmUp(BuildContext context) => MediaQuery.of(context).size.width >= sm;
  static bool isMdDown(BuildContext context) => MediaQuery.of(context).size.width < lg;
  static bool isMdUp(BuildContext context) => MediaQuery.of(context).size.width >= md;
  static bool isLgDown(BuildContext context) => MediaQuery.of(context).size.width < xl;
  static bool isLgUp(BuildContext context) => MediaQuery.of(context).size.width >= lg;

  // دوال مساعدة للحصول على القيمة المناسبة حسب حجم الشاشة
  static T getValueByWidth<T>({
    required BuildContext context,
    required T xs,
    T? sm,
    T? md,
    T? lg,
    T? xl,
  }) {
    double width = MediaQuery.of(context).size.width;
    if (width >= AppBreakpoints.xl && xl != null) return xl;
    if (width >= AppBreakpoints.lg && lg != null) return lg;
    if (width >= AppBreakpoints.md && md != null) return md;
    if (width >= AppBreakpoints.sm && sm != null) return sm;
    return xs;
  }

  // دوال مساعدة للحصول على القيمة المناسبة حسب اتجاه الشاشة
  static T getValueByOrientation<T>({
    required BuildContext context,
    required T portrait,
    required T landscape,
  }) {
    return MediaQuery.of(context).orientation == Orientation.portrait
        ? portrait
        : landscape;
  }

  // دوال مساعدة للحصول على القيمة المناسبة حسب نوع الجهاز
  static T getValueByPlatform<T>({
    required BuildContext context,
    required T mobile,
    required T tablet,
    required T desktop,
  }) {
    double width = MediaQuery.of(context).size.width;
    if (width >= AppBreakpoints.lg) return desktop;
    if (width >= AppBreakpoints.sm) return tablet;
    return mobile;
  }

  // دوال مساعدة للحصول على عدد الأعمدة المناسب حسب حجم الشاشة
  static int getGridColumns(BuildContext context) {
    return getValueByWidth<int>(
      context: context,
      xs: 1,
      sm: 2,
      md: 3,
      lg: 4,
      xl: 6,
    );
  }

  // دوال مساعدة للحصول على المسافة بين العناصر حسب حجم الشاشة
  static double getSpacing(BuildContext context) {
    return getValueByWidth<double>(
      context: context,
      xs: 8,
      sm: 16,
      md: 24,
      lg: 32,
      xl: 40,
    );
  }

  // دوال مساعدة للحصول على الهوامش حسب حجم الشاشة
  static EdgeInsets getPadding(BuildContext context) {
    return getValueByWidth<EdgeInsets>(
      context: context,
      xs: const EdgeInsets.all(8),
      sm: const EdgeInsets.all(16),
      md: const EdgeInsets.all(24),
      lg: const EdgeInsets.all(32),
      xl: const EdgeInsets.all(40),
    );
  }

  // دوال مساعدة للحصول على حجم الخط حسب حجم الشاشة
  static double getFontSize(BuildContext context) {
    return getValueByWidth<double>(
      context: context,
      xs: 12,
      sm: 14,
      md: 16,
      lg: 18,
      xl: 20,
    );
  }

  // دوال مساعدة للحصول على ارتفاع السطر حسب حجم الشاشة
  static double getLineHeight(BuildContext context) {
    return getValueByWidth<double>(
      context: context,
      xs: 1.2,
      sm: 1.4,
      md: 1.6,
      lg: 1.8,
      xl: 2.0,
    );
  }
}
