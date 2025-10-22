import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class ThemeConstants {
  // ثوابت عامة للثيم
  static const double defaultBorderRadius = 8.0;
  static const double defaultElevation = 2.0;
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Curve defaultAnimationCurve = Curves.easeInOut;

  // المسافات والهوامش
  static const double smallSpacing = 8.0;
  static const double mediumSpacing = 16.0;
  static const double largeSpacing = 24.0;
  static const double extraLargeSpacing = 32.0;

  // الظلال
  static List<BoxShadow> get defaultShadow => [
    BoxShadow(
      color: AppColors.shadow.withValues(alpha: 0.12),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get elevatedShadow => [
    BoxShadow(
      color: Colors.black.withAlpha(38),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  // حدود العناصر
  static BorderRadius get defaultBorderRadiusValue => BorderRadius.circular(defaultBorderRadius);
  
  static BorderRadius get circularBorderRadius => BorderRadius.circular(999);

  // أحجام العناصر
  static const Size smallButtonSize = Size(80, 36);
  static const Size mediumButtonSize = Size(120, 48);
  static const Size largeButtonSize = Size(160, 56);

  // المسافات الداخلية للعناصر
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets cardPadding = EdgeInsets.all(16);
  static const EdgeInsets dialogPadding = EdgeInsets.all(24);
  static const EdgeInsets listTilePadding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);

  // نسب العناصر
  static const double cardAspectRatio = 16 / 9;
  static const double imageAspectRatio = 4 / 3;
  static const double bannerAspectRatio = 21 / 9;

  // أقصى وأدنى قيم
  static const double maxContentWidth = 1200;
  static const double minButtonWidth = 80;
  static const double maxButtonWidth = 320;
  static const double minInputHeight = 48;
  static const double maxInputHeight = 56;

  // الحدود
  static BorderSide get defaultBorderSide => BorderSide(
    color: AppColors.border.withValues(alpha: 0.12),
    width: 1,
  );

  static Color get overlayColor => Colors.black.withAlpha(51);
}
