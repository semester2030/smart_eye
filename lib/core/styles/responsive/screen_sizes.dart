import 'package:flutter/material.dart';

class ScreenSizes {
  // أحجام الشاشات الأساسية
  static const double xs = 0;
  static const double sm = 600;
  static const double md = 960;
  static const double lg = 1280;
  static const double xl = 1920;

  // نسب الشاشات
  static const double ratio4x3 = 4 / 3;
  static const double ratio16x9 = 16 / 9;
  static const double ratio21x9 = 21 / 9;
  static const double ratioGolden = 1.618;

  // أحجام الشاشات المحددة
  static const Size mobile = Size(360, 640);
  static const Size tablet = Size(768, 1024);
  static const Size desktop = Size(1366, 768);
  static const Size tv = Size(1920, 1080);

  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  // Screen width breakpoints
  static const double mobileMaxWidth = mobileBreakpoint - 1;
  static const double tabletMinWidth = mobileBreakpoint;
  static const double tabletMaxWidth = tabletBreakpoint - 1;
  static const double desktopMinWidth = tabletBreakpoint;

  // Screen height breakpoints
  static const double shortScreenHeight = 600;
  static const double mediumScreenHeight = 800;
  static const double tallScreenHeight = 1000;

  // Content width constraints
  static const double maxContentWidth = 1440;
  static const double optimalContentWidth = 1200;
  static const double minContentPadding = 16;

  // Grid breakpoints
  static const int mobileColumns = 4;
  static const int tabletColumns = 8;
  static const int desktopColumns = 12;

  // دوال مساعدة للتحقق من حجم الشاشة
  static bool isXs(BuildContext context) => MediaQuery.of(context).size.width < sm;
  static bool isSm(BuildContext context) => MediaQuery.of(context).size.width >= sm && MediaQuery.of(context).size.width < md;
  static bool isMd(BuildContext context) => MediaQuery.of(context).size.width >= md && MediaQuery.of(context).size.width < lg;
  static bool isLg(BuildContext context) => MediaQuery.of(context).size.width >= lg && MediaQuery.of(context).size.width < xl;
  static bool isXl(BuildContext context) => MediaQuery.of(context).size.width >= xl;

  // دوال مساعدة للتحقق من نوع الجهاز
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  // دوال مساعدة للتحقق من اتجاه الشاشة
  static Orientation getOrientation(BuildContext context) =>
      MediaQuery.of(context).orientation;

  static bool isPortrait(BuildContext context) =>
      getOrientation(context) == Orientation.portrait;

  static bool isLandscape(BuildContext context) =>
      getOrientation(context) == Orientation.landscape;

  // دوال مساعدة للحصول على أبعاد الشاشة
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;
  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;
  static Size size(BuildContext context) => MediaQuery.of(context).size;
  static double aspectRatio(BuildContext context) => MediaQuery.of(context).size.aspectRatio;
  static EdgeInsets padding(BuildContext context) => MediaQuery.of(context).padding;
  static EdgeInsets viewInsets(BuildContext context) => MediaQuery.of(context).viewInsets;
  static EdgeInsets viewPadding(BuildContext context) => MediaQuery.of(context).viewPadding;
  static double devicePixelRatio(BuildContext context) => MediaQuery.of(context).devicePixelRatio;
  static TextScaler textScaler(BuildContext context) => MediaQuery.of(context).textScaler;
  static Brightness platformBrightness(BuildContext context) => MediaQuery.of(context).platformBrightness;

  // دوال مساعدة للحصول على النسب المئوية
  static double percentageWidth(BuildContext context, double percentage) => width(context) * percentage;
  static double percentageHeight(BuildContext context, double percentage) => height(context) * percentage;

  // دوال مساعدة للحصول على القيم المناسبة حسب حجم الشاشة
  static T getValueByWidth<T>({
    required BuildContext context,
    required T xs,
    T? sm,
    T? md,
    T? lg,
    T? xl,
  }) {
    double width = MediaQuery.of(context).size.width;
    if (width >= ScreenSizes.xl && xl != null) return xl;
    if (width >= ScreenSizes.lg && lg != null) return lg;
    if (width >= ScreenSizes.md && md != null) return md;
    if (width >= ScreenSizes.sm && sm != null) return sm;
    return xs;
  }

  // دوال مساعدة للحصول على القيم المناسبة حسب نوع الجهاز
  static T getValueByDevice<T>({
    required BuildContext context,
    required T mobile,
    required T tablet,
    required T desktop,
  }) {
    if (isDesktop(context)) return desktop;
    if (isTablet(context)) return tablet;
    return mobile;
  }

  // دوال مساعدة للحصول على القيم المناسبة حسب اتجاه الشاشة
  static T getValueByOrientation<T>({
    required BuildContext context,
    required T portrait,
    required T landscape,
  }) {
    return isPortrait(context) ? portrait : landscape;
  }

  static double getResponsiveFontSize(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context)) {
      return desktop ?? tablet ?? mobile * 1.5;
    }
    if (isTablet(context)) {
      return tablet ?? mobile * 1.25;
    }
    return mobile;
  }

  static double getResponsiveWidth(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context)) {
      return desktop ?? tablet ?? mobile * 1.5;
    }
    if (isTablet(context)) {
      return tablet ?? mobile * 1.25;
    }
    return mobile;
  }

  static double getResponsiveHeight(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context)) {
      return desktop ?? tablet ?? mobile * 1.5;
    }
    if (isTablet(context)) {
      return tablet ?? mobile * 1.25;
    }
    return mobile;
  }

  static EdgeInsets getResponsivePadding(BuildContext context) {
    if (isDesktop(context)) {
      return const EdgeInsets.symmetric(horizontal: 32, vertical: 24);
    } else if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 20);
    } else {
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 16);
    }
  }

  static double getResponsiveValue(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context)) {
      return desktop ?? tablet ?? mobile * 1.5;
    }
    if (isTablet(context)) {
      return tablet ?? mobile * 1.25;
    }
    return mobile;
  }

  static double getScreenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double getScreenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static Size getScreenSize(BuildContext context) =>
      MediaQuery.of(context).size;

  // Utility methods to check screen height
  static bool isShortScreen(BuildContext context) {
    return MediaQuery.of(context).size.height <= shortScreenHeight;
  }

  static bool isMediumScreen(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return height > shortScreenHeight && height <= mediumScreenHeight;
  }

  static bool isTallScreen(BuildContext context) {
    return MediaQuery.of(context).size.height > tallScreenHeight;
  }

  // Get optimal content width based on screen size
  static double getOptimalContentWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth >= maxContentWidth) {
      return optimalContentWidth;
    } else {
      return screenWidth - (2 * minContentPadding);
    }
  }

  // Get number of grid columns based on screen size
  static int getGridColumns(BuildContext context) {
    if (isDesktop(context)) {
      return desktopColumns;
    } else if (isTablet(context)) {
      return tabletColumns;
    } else {
      return mobileColumns;
    }
  }

  // Get responsive margin based on screen size
  static EdgeInsets getResponsiveMargin(BuildContext context) {
    if (isDesktop(context)) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 20);
    } else if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
    } else {
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
    }
  }

  // Get responsive spacing based on screen size
  static double getResponsiveSpacing(BuildContext context) {
    if (isDesktop(context)) {
      return 24.0;
    } else if (isTablet(context)) {
      return 20.0;
    } else {
      return 16.0;
    }
  }

  static double responsiveWidth(BuildContext context, double percentage) =>
      width(context) * percentage;

  static double responsiveHeight(BuildContext context, double percentage) =>
      height(context) * percentage;

  static EdgeInsets responsivePadding(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.all(16.0);
    } else if (isTablet(context)) {
      return const EdgeInsets.all(24.0);
    } else {
      return const EdgeInsets.all(32.0);
    }
  }

  static double responsiveFontSize(BuildContext context, double size) {
    if (isMobile(context)) {
      return size;
    } else if (isTablet(context)) {
      return size * 1.2;
    } else {
      return size * 1.4;
    }
  }
}
