import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../typography/app_text_styles.dart';
import '../icons/icon_theme.dart';
import 'theme_constants.dart';

class DarkTheme {
  static ThemeData get theme => ThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.backgroundDark,
        colorScheme: const ColorScheme.dark().copyWith(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          error: AppColors.error,
          surface: AppColors.surfaceDark,
          onSurface: AppColors.textDark,
        ),

        // تنسيق النصوص
        textTheme: TextTheme(
          displayLarge: AppTextStyles.displayLargeStyle.copyWith(color: AppColors.textDark),
          displayMedium: AppTextStyles.displayMediumStyle.copyWith(color: AppColors.textDark),
          displaySmall: AppTextStyles.displaySmallStyle.copyWith(color: AppColors.textDark),
          headlineLarge: AppTextStyles.headlineLargeStyle.copyWith(color: AppColors.textDark),
          headlineMedium: AppTextStyles.headlineMediumStyle.copyWith(color: AppColors.textDark),
          headlineSmall: AppTextStyles.headlineSmallStyle.copyWith(color: AppColors.textDark),
          titleLarge: AppTextStyles.titleLargeStyle.copyWith(color: AppColors.textDark),
          titleMedium: AppTextStyles.titleMediumStyle.copyWith(color: AppColors.textDark),
          titleSmall: AppTextStyles.titleSmallStyle.copyWith(color: AppColors.textDark),
          bodyLarge: AppTextStyles.bodyLargeStyle.copyWith(color: AppColors.textDark),
          bodyMedium: AppTextStyles.bodyMediumStyle.copyWith(color: AppColors.textDark),
          bodySmall: AppTextStyles.bodySmallStyle.copyWith(color: AppColors.textDark),
          labelLarge: AppTextStyles.labelLargeStyle.copyWith(color: AppColors.textDark),
          labelMedium: AppTextStyles.labelMediumStyle.copyWith(color: AppColors.textDark),
          labelSmall: AppTextStyles.labelSmallStyle.copyWith(color: AppColors.textDark),
        ),

        // تنسيق الأيقونات
        iconTheme: AppIconTheme.darkTheme,
        primaryIconTheme: AppIconTheme.primary,

        // تنسيق الأزرار
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: ThemeConstants.buttonPadding,
            shape: RoundedRectangleBorder(
              borderRadius: ThemeConstants.defaultBorderRadiusValue,
            ),
            elevation: ThemeConstants.defaultElevation,
          ),
        ),

        // تنسيق حقول الإدخال
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
          filled: true,
          fillColor: AppColors.surfaceDark,
          contentPadding: const EdgeInsets.all(ThemeConstants.mediumSpacing),
        ),

        // تنسيق البطاقات
        cardTheme: CardThemeData(
          elevation: ThemeConstants.defaultElevation,
          shape: RoundedRectangleBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
          color: AppColors.surfaceDark,
        ),

        // تنسيق مربعات الحوار
        dialogTheme: DialogThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
          elevation: ThemeConstants.defaultElevation,
          backgroundColor: AppColors.surfaceDark,
        ),

        // تنسيق شريط التطبيق
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: AppColors.surfaceDark,
          foregroundColor: AppColors.textDark,
          centerTitle: true,
        ),

        // تنسيق القوائم
        listTileTheme: ListTileThemeData(
          tileColor: AppColors.surfaceDark,
          selectedTileColor: AppColors.primary.withAlpha(25),
        ),

        // تنسيقات إضافية
        dividerTheme: DividerThemeData(
          color: AppColors.dividerDark,
          thickness: 1,
        ),
        
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.surfaceDark,
          contentTextStyle: AppTextStyles.bodyMediumStyle.copyWith(color: AppColors.textDark),
          shape: RoundedRectangleBorder(
            borderRadius: ThemeConstants.defaultBorderRadiusValue,
          ),
        ),

        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.surfaceDark,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textDark.withAlpha(153),
        ),

        tabBarTheme: TabBarThemeData(
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textDark.withAlpha(153),
          indicatorColor: AppColors.primary,
        ),
      );
}
