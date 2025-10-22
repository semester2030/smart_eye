import 'package:flutter/material.dart';

class AppAnimations {
  // حركات الانتقال
  static const Duration pageTransition = Duration(milliseconds: 300);
  static const Duration fadeTransition = Duration(milliseconds: 200);
  static const Duration scaleTransition = Duration(milliseconds: 250);

  // حركات التفاعل
  static const Duration buttonPress = Duration(milliseconds: 100);
  static const Duration rippleEffect = Duration(milliseconds: 400);
  static const Duration hoverEffect = Duration(milliseconds: 150);

  // حركات التحميل
  static const Duration loadingSpinner = Duration(milliseconds: 800);
  static const Duration shimmerEffect = Duration(milliseconds: 1000);
  static const Duration progressBar = Duration(milliseconds: 500);

  // حركات خاصة بالمراقبة
  static const Duration cameraFocus = Duration(milliseconds: 200);
  static const Duration cameraZoom = Duration(milliseconds: 300);

  // حركات خاصة بالتحليل
  static const Duration analysisProgress = Duration(milliseconds: 600);
  static const Duration dataUpdate = Duration(milliseconds: 400);

  // حركات التنبيهات
  static const Duration notificationShow = Duration(milliseconds: 300);
  static const Duration notificationHide = Duration(milliseconds: 250);
  static const Duration alertShow = Duration(milliseconds: 200);

  // منحنيات الحركة
  static const Curve standardCurve = Curves.easeInOut;
  static const Curve bounceCurve = Curves.elasticOut;
  static const Curve smoothCurve = Curves.fastOutSlowIn;
} 
