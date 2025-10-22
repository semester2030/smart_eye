import 'package:flutter/material.dart';

class HeroAnimations {
  static Hero createHero({
    required String tag,
    required Widget child,
    bool createRectTween = true,
  }) {
    return Hero(
      tag: tag,
      child: child,
      createRectTween: createRectTween
          ? (begin, end) => MaterialRectArcTween(begin: begin, end: end)
          : null,
      flightShuttleBuilder: (
        BuildContext flightContext,
        Animation<double> animation,
        HeroFlightDirection flightDirection,
        BuildContext fromHeroContext,
        BuildContext toHeroContext,
      ) {
        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            return Transform.scale(
              scale: Tween<double>(begin: 0.8, end: 1.0).evaluate(animation),
              child: child,
            );
          },
          child: child,
        );
      },
    );
  }
}
