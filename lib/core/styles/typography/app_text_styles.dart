import 'package:flutter/material.dart';
import 'font_family.dart';
import '../colors/app_colors.dart';

class AppTextStyles {
  // أحجام الخطوط
  static const double displayLarge = 57.0;
  static const double displayMedium = 45.0;
  static const double displaySmall = 36.0;
  static const double headlineLarge = 32.0;
  static const double headlineMedium = 28.0;
  static const double headlineSmall = 24.0;
  static const double titleLarge = 22.0;
  static const double titleMedium = 16.0;
  static const double titleSmall = 14.0;
  static const double bodyLarge = 16.0;
  static const double bodyMedium = 14.0;
  static const double bodySmall = 12.0;
  static const double labelLarge = 14.0;
  static const double labelMedium = 12.0;
  static const double labelSmall = 11.0;

  // أوزان الخطوط
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;

  // أنماط النصوص الرئيسية
  static TextStyle get displayLargeStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 57,
        fontWeight: AppFontFamily.bold,
        letterSpacing: -0.25,
        height: 1.12,
      );

  static TextStyle get displayMediumStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 45,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0,
        height: 1.16,
      );

  static TextStyle get displaySmallStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 36,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0,
        height: 1.22,
      );

  static TextStyle get headlineLargeStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 32,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0,
        height: 1.25,
      );

  static TextStyle get headlineMediumStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 28,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0,
        height: 1.29,
      );

  static TextStyle get headlineSmallStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 24,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0,
        height: 1.33,
      );

  static TextStyle get titleLargeStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 22,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0,
        height: 1.27,
      );

  static TextStyle get titleMediumStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 16,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.15,
        height: 1.5,
      );

  static TextStyle get titleSmallStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 14,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.1,
        height: 1.43,
      );

  static TextStyle get bodyLargeStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 16,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.5,
        height: 1.5,
      );

  static TextStyle get bodyMediumStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 14,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.25,
        height: 1.43,
      );

  static TextStyle get bodySmallStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 12,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.4,
        height: 1.33,
      );

  static TextStyle get labelLargeStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 14,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.1,
        height: 1.43,
      );

  static TextStyle get labelMediumStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 12,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.5,
        height: 1.33,
      );

  static TextStyle get labelSmallStyle => TextStyle(
        fontFamily: AppFontFamily.primary,
        fontSize: 11,
        fontWeight: AppFontFamily.bold,
        letterSpacing: 0.5,
        height: 1.45,
      );

  // أنماط النصوص للعناصر المختلفة
  static TextStyle get button => labelLargeStyle.copyWith(
        fontFamily: AppFontFamily.button,
        fontWeight: medium,
      );

  static TextStyle get caption => bodySmallStyle.copyWith(
        fontFamily: AppFontFamily.caption,
        fontWeight: regular,
      );

  static TextStyle get overline => labelSmallStyle.copyWith(
        fontFamily: AppFontFamily.primary,
        fontWeight: medium,
        letterSpacing: 1.5,
      );

  static TextStyle get code => bodyMediumStyle.copyWith(
        fontFamily: AppFontFamily.code,
        fontWeight: regular,
      );

  // دوال مساعدة لإنشاء أنماط مخصصة
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }

  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }

  static TextStyle withHeight(TextStyle style, double height) {
    return style.copyWith(height: height);
  }

  static TextStyle withLetterSpacing(TextStyle style, double letterSpacing) {
    return style.copyWith(letterSpacing: letterSpacing);
  }

  static TextStyle withFontFamily(TextStyle style, String fontFamily) {
    return style.copyWith(fontFamily: fontFamily);
  }

  // أنماط النصوص للحالات المختلفة
  static TextStyle get error => bodySmallStyle.copyWith(
        color: Colors.red,
        fontWeight: medium,
      );

  static TextStyle get success => bodySmallStyle.copyWith(
        color: Colors.green,
        fontWeight: medium,
      );

  static TextStyle get warning => bodySmallStyle.copyWith(
        color: Colors.orange,
        fontWeight: medium,
      );

  static TextStyle get info => bodySmallStyle.copyWith(
        color: Colors.blue,
        fontWeight: medium,
      );

  static TextStyle get disabled => bodySmallStyle.copyWith(
        color: Colors.grey,
        fontWeight: regular,
      );

  // أنماط النصوص للأقسام المختلفة
  static TextStyle get appBarTitle => titleLargeStyle.copyWith(
        color: Colors.white,
        fontWeight: medium,
      );

  static TextStyle get drawerItem => bodyLargeStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get bottomNavLabel => labelSmallStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get dialogTitle => headlineSmallStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get cardTitle => titleMediumStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get listTileTitle => bodyLargeStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get listTileSubtitle => bodyMediumStyle.copyWith(
        color: Colors.grey,
      );

  static TextStyle get inputLabel => labelMediumStyle.copyWith(
        color: Colors.grey,
      );

  static TextStyle get inputError => labelSmallStyle.copyWith(
        color: Colors.red,
      );

  static TextStyle get inputHelper => labelSmallStyle.copyWith(
        color: Colors.grey,
      );

  static TextStyle get tooltipText => labelSmallStyle.copyWith(
        color: Colors.white,
      );

  static TextStyle get snackbarText => bodyMediumStyle.copyWith(
        color: Colors.white,
      );

  static TextStyle get chipText => labelMediumStyle;

  static TextStyle get badgeText => labelSmallStyle.copyWith(
        color: Colors.white,
      );

  static TextStyle get bannerText => bodyMediumStyle;

  static TextStyle get tabText => labelLargeStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get menuItem => bodyMediumStyle;

  static TextStyle get expansionTitle => bodyLargeStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get stepperTitle => bodyLargeStyle.copyWith(
        fontWeight: medium,
      );

  static TextStyle get stepperSubtitle => bodyMediumStyle.copyWith(
        color: Colors.grey,
      );

  static TextStyle get buttonTextStyle => button.copyWith(
        color: Colors.white,
        fontWeight: medium,
      );

  static final buttonStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
} 
