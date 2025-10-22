import 'package:flutter/material.dart';

class AppIconTheme {
  // الحجم الافتراضي للأيقونات
  static const double defaultSize = 24.0;
  static const double smallSize = 16.0;
  static const double mediumSize = 24.0;
  static const double largeSize = 32.0;
  static const double extraLargeSize = 48.0;

  // سمات الأيقونات للوضع الفاتح
  static IconThemeData get lightTheme => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  // سمات الأيقونات للوضع الداكن
  static IconThemeData get darkTheme => const IconThemeData(
        color: Colors.white70,
        size: defaultSize,
        opacity: 1.0,
      );

  // سمات الأيقونات للحالات المختلفة
  static IconThemeData get primary => const IconThemeData(
        color: Colors.blue,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get secondary => const IconThemeData(
        color: Colors.grey,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get success => const IconThemeData(
        color: Colors.green,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get error => const IconThemeData(
        color: Colors.red,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get warning => const IconThemeData(
        color: Colors.orange,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get info => const IconThemeData(
        color: Colors.blue,
        size: defaultSize,
        opacity: 1.0,
      );

  // سمات الأيقونات للحالات التفاعلية
  static IconThemeData get disabled => const IconThemeData(
        color: Colors.grey,
        size: defaultSize,
        opacity: 0.5,
      );

  static IconThemeData get pressed => const IconThemeData(
        color: Colors.blue,
        size: defaultSize,
        opacity: 0.8,
      );

  static IconThemeData get focused => const IconThemeData(
        color: Colors.blue,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get hovered => const IconThemeData(
        color: Colors.blue,
        size: defaultSize,
        opacity: 0.9,
      );

  // دوال مساعدة لإنشاء سمات مخصصة
  static IconThemeData custom({
    Color? color,
    double? size,
    double? opacity,
  }) {
    return IconThemeData(
      color: color,
      size: size ?? defaultSize,
      opacity: opacity ?? 1.0,
    );
  }

  static IconThemeData withColor(Color color) {
    return IconThemeData(
      color: color,
      size: defaultSize,
      opacity: 1.0,
    );
  }

  static IconThemeData withSize(double size) {
    return IconThemeData(
      color: Colors.black87,
      size: size,
      opacity: 1.0,
    );
  }

  static IconThemeData withOpacity(double opacity) {
    return IconThemeData(
      color: Colors.black87,
      size: defaultSize,
      opacity: opacity,
    );
  }

  // سمات الأيقونات للأقسام المختلفة
  static IconThemeData get appBar => const IconThemeData(
        color: Colors.white,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get drawer => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get bottomNav => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get floatingActionButton => const IconThemeData(
        color: Colors.white,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get button => const IconThemeData(
        color: Colors.white,
        size: smallSize,
        opacity: 1.0,
      );

  static IconThemeData get input => const IconThemeData(
        color: Colors.grey,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get card => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get listTile => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get dialog => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get menu => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get popupMenu => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get tooltip => const IconThemeData(
        color: Colors.white,
        size: smallSize,
        opacity: 1.0,
      );

  static IconThemeData get chip => const IconThemeData(
        color: Colors.black87,
        size: smallSize,
        opacity: 1.0,
      );

  static IconThemeData get badge => const IconThemeData(
        color: Colors.white,
        size: smallSize,
        opacity: 1.0,
      );

  static IconThemeData get banner => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get expansion => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get stepper => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );

  static IconThemeData get tabs => const IconThemeData(
        color: Colors.black87,
        size: defaultSize,
        opacity: 1.0,
      );
}
