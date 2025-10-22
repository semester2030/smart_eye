import 'package:flutter/material.dart';
import '../app_animations.dart';

class PageTransitions {
  static PageRouteBuilder createFadeTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: AppAnimations.fadeTransition,
    );
  }

  static PageRouteBuilder createSlideTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: AppAnimations.smoothCurve,
            ),
          ),
          child: child,
        );
      },
      transitionDuration: AppAnimations.pageTransition,
    );
  }

  static PageRouteBuilder createScaleTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(
              parent: animation,
              curve: AppAnimations.standardCurve,
            ),
          ),
          child: child,
        );
      },
      transitionDuration: AppAnimations.scaleTransition,
    );
  }
}
