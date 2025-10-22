import 'package:flutter/material.dart';
import '../../styles/theme/theme_constants.dart';

class CardWidget extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final double? elevation;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;
  final bool isLoading;
  final double? width;
  final double? height;

  const CardWidget({
    Key? key,
    required this.child,
    this.backgroundColor,
    this.elevation,
    this.padding,
    this.borderRadius,
    this.boxShadow,
    this.onTap,
    this.isLoading = false,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: borderRadius ?? ThemeConstants.defaultBorderRadiusValue,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor ?? Theme.of(context).cardColor,
            borderRadius: borderRadius ?? ThemeConstants.defaultBorderRadiusValue,
            boxShadow: boxShadow ?? [
              BoxShadow(
                color: Colors.black.withAlpha(51),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: borderRadius ?? ThemeConstants.defaultBorderRadiusValue,
            child: Stack(
              children: [
                Padding(
                  padding: padding ?? ThemeConstants.cardPadding,
                  child: child,
                ),
                if (isLoading)
                  Container(
                    color: Colors.black.withAlpha(51),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 
