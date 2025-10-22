import 'package:flutter/material.dart';
import '../app_animations.dart';

class CustomAnimations {
  static Animation<double> createPulseAnimation(AnimationController controller) {
    return Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(
        parent: controller,
        curve: AppAnimations.bounceCurve,
      ),
    );
  }

  static Animation<double> createShakeAnimation(AnimationController controller) {
    return Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  static Animation<double> createBounceAnimation(AnimationController controller) {
    return Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: AppAnimations.bounceCurve,
      ),
    );
  }
}
