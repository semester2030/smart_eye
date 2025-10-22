import 'package:flutter/material.dart';

class AppDimensions {
  // الهوامش والمسافات
  static const double extraSmallSpacing = 4.0;
  static const double smallSpacing = 8.0;
  static const double mediumSpacing = 16.0;
  static const double largeSpacing = 24.0;
  static const double extraLargeSpacing = 32.0;

  // نصف قطر الحواف
  static const double smallRadius = 4.0;
  static const double mediumRadius = 8.0;
  static const double largeRadius = 12.0;
  static const double extraLargeRadius = 16.0;
  static const double circularRadius = 999.0;

  // أحجام الخط
  static const double smallFontSize = 12.0;
  static const double mediumFontSize = 14.0;
  static const double largeFontSize = 16.0;
  static const double headingFontSize = 20.0;
  static const double titleFontSize = 24.0;

  // أحجام الأيقونات
  static const double smallIconSize = 16.0;
  static const double mediumIconSize = 24.0;
  static const double largeIconSize = 32.0;
  static const double extraLargeIconSize = 48.0;

  // ارتفاعات العناصر
  static const double buttonHeight = 48.0;
  static const double inputHeight = 56.0;
  static const double appBarHeight = 56.0;
  static const double bottomBarHeight = 64.0;
  static const double tabBarHeight = 48.0;
  static const double listTileHeight = 56.0;
  static const double cardHeight = 80.0;
  static const double dialogHeaderHeight = 64.0;

  // عروض العناصر
  static const double buttonMinWidth = 120.0;
  static const double inputMinWidth = 200.0;
  static const double tooltipWidth = 200.0;
  static const double stepperWidth = 280.0;
  static const double dialogWidth = 320.0;
  static const double bottomSheetWidth = 360.0;
  static const double drawerWidth = 280.0;
  static const double maxContentWidth = 1200.0;

  // الحدود
  static const double borderWidth = 1.0;
  static const double thickBorderWidth = 2.0;
  static const double focusBorderWidth = 2.0;

  // الظلال
  static const double smallElevation = 2.0;
  static const double mediumElevation = 4.0;
  static const double largeElevation = 8.0;
  static const double extraLargeElevation = 16.0;

  // نقاط الكسر للشاشة
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 900.0;
  static const double desktopBreakpoint = 1200.0;

  // أحجام الشاشة
  static Size get screenSize => MediaQueryData.fromView(
        WidgetsBinding.instance.platformDispatcher.views.first,
      ).size;
  
  static double get screenWidth => screenSize.width;
  static double get screenHeight => screenSize.height;
  
  // الهوامش الآمنة
  static EdgeInsets get screenPadding => MediaQueryData.fromView(
        WidgetsBinding.instance.platformDispatcher.views.first,
      ).padding;

  // أبعاد خاصة بالمراقبة
  static const double cameraPreviewHeight = 240.0;
  static const double monitoringCardHeight = 160.0;
  static const double monitoringGraphHeight = 200.0;
  static const double monitoringStatusSize = 12.0;

  // أبعاد خاصة بالتحليل
  static const double analysisChartHeight = 300.0;
  static const double analysisCardWidth = 320.0;
  static const double analysisImageSize = 120.0;
} 
