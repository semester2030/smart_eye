import 'package:flutter/material.dart';
import 'app_colors.dart';

class ThemeColors {
  static ColorScheme get light => ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        secondary: AppColors.secondary,
        onSecondary: AppColors.white,
        error: AppColors.error,
        onError: AppColors.white,
        surface: AppColors.white,
        onSurface: AppColors.black,
        surfaceContainerHighest: AppColors.grey.shade100,
        onSurfaceVariant: AppColors.black,
      );

  static ColorScheme get dark => ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        secondary: AppColors.secondary,
        onSecondary: AppColors.white,
        error: AppColors.error,
        onError: AppColors.white,
        surface: AppColors.grey.shade900,
        onSurface: AppColors.white,
        surfaceContainerHighest: AppColors.grey.shade800,
        onSurfaceVariant: AppColors.white,
      );
} 
