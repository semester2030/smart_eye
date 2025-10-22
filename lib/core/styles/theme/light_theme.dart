import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../colors/theme_colors.dart';
import '../typography/app_text_styles.dart';
import '../icons/icon_theme.dart';
import 'theme_constants.dart';

class LightTheme {
  // تعريف الأنماط الخاصة بالأزرار
  static final ButtonStyle successButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.success,
    foregroundColor: AppColors.white,
    padding: ThemeConstants.buttonPadding,
    shape: RoundedRectangleBorder(
      borderRadius: ThemeConstants.defaultBorderRadiusValue,
    ),
    elevation: ThemeConstants.defaultElevation,
  );

  static final ButtonStyle errorButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.error,
    foregroundColor: AppColors.white,
    padding: ThemeConstants.buttonPadding,
    shape: RoundedRectangleBorder(
      borderRadius: ThemeConstants.defaultBorderRadiusValue,
    ),
    elevation: ThemeConstants.defaultElevation,
  );

  static ThemeData get theme => ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.backgroundLight,
        colorScheme: ThemeColors.light,

        // تنسيق النصوص
        textTheme: TextTheme(
          displayLarge: AppTextStyles.displayLargeStyle,
          displayMedium: AppTextStyles.displayMediumStyle,
          displaySmall: AppTextStyles.displaySmallStyle,
          headlineLarge: AppTextStyles.headlineLargeStyle,
          headlineMedium: AppTextStyles.headlineMediumStyle,
          headlineSmall: AppTextStyles.headlineSmallStyle,
          titleLarge: AppTextStyles.titleLargeStyle,
          titleMedium: AppTextStyles.titleMediumStyle,
          titleSmall: AppTextStyles.titleSmallStyle,
          bodyLarge: AppTextStyles.bodyLargeStyle,
          bodyMedium: AppTextStyles.bodyMediumStyle,
          bodySmall: AppTextStyles.bodySmallStyle,
          labelLarge: AppTextStyles.labelLargeStyle,
          labelMedium: AppTextStyles.labelMediumStyle,
          labelSmall: AppTextStyles.labelSmallStyle,
        ),

        // تنسيق الأيقونات
        iconTheme: AppIconTheme.lightTheme,
        primaryIconTheme: AppIconTheme.primary,

        // تنسيق الأزرار
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            padding: WidgetStateProperty.all(ThemeConstants.buttonPadding),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: ThemeConstants.defaultBorderRadiusValue,
              ),
            ),
            elevation: WidgetStateProperty.all(ThemeConstants.defaultElevation),
            foregroundColor: WidgetStateProperty.all(AppColors.white),
            backgroundColor: WidgetStateProperty.all(AppColors.primary),
          ),
        ),

        // تنسيق حقول الإدخال
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
          filled: true,
          fillColor: AppColors.surfaceLight,
          contentPadding: const EdgeInsets.all(ThemeConstants.mediumSpacing),
        ),

        // تنسيق البطاقات
        cardTheme: CardThemeData(
          elevation: ThemeConstants.defaultElevation,
          shape: RoundedRectangleBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
          color: AppColors.surfaceLight,
        ),

        // تنسيق مربعات الحوار
        dialogTheme: DialogThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
          elevation: ThemeConstants.defaultElevation,
          backgroundColor: AppColors.surfaceLight,
        ),

        // تنسيق شريط التطبيق
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          centerTitle: true,
        ),

        // تنسيق القوائم
        listTileTheme: ListTileThemeData(
          tileColor: AppColors.surfaceLight,
          selectedTileColor: AppColors.primary.withAlpha(25),
        ),

        // تنسيقات إضافية
        dividerTheme: DividerThemeData(
          color: AppColors.dividerLight,
          thickness: 1,
        ),
        
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.surfaceLight,
          contentTextStyle: AppTextStyles.bodyMediumStyle,
          shape: RoundedRectangleBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
        ),

        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.surfaceLight,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textLight.withAlpha(153),
        ),

        tabBarTheme: TabBarThemeData(
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textLight.withAlpha(153),
          indicatorColor: AppColors.primary,
        ),
      );
}
