import 'package:flutter/material.dart';
import 'screen_sizes.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    Key? key,
    required this.mobile,
    this.tablet,
    this.desktop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (ScreenSizes.isDesktop(context)) {
          return desktop ?? tablet ?? mobile;
        }
        if (ScreenSizes.isTablet(context)) {
          return tablet ?? mobile;
        }
        return mobile;
      },
    );
  }
}

class ResponsiveLayoutBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, BoxConstraints constraints) mobileBuilder;
  final Widget Function(BuildContext context, BoxConstraints constraints)? tabletBuilder;
  final Widget Function(BuildContext context, BoxConstraints constraints)? desktopBuilder;

  const ResponsiveLayoutBuilder({
    Key? key,
    required this.mobileBuilder,
    this.tabletBuilder,
    this.desktopBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (ScreenSizes.isDesktop(context)) {
          return desktopBuilder?.call(context, constraints) ??
                 tabletBuilder?.call(context, constraints) ??
                 mobileBuilder(context, constraints);
        }
        if (ScreenSizes.isTablet(context)) {
          return tabletBuilder?.call(context, constraints) ??
                 mobileBuilder(context, constraints);
        }
        return mobileBuilder(context, constraints);
      },
    );
  }
}

class ResponsiveGridView extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final EdgeInsets? padding;
  final int? mobileColumns;
  final int? tabletColumns;
  final int? desktopColumns;

  const ResponsiveGridView({
    Key? key,
    required this.children,
    this.spacing = 16.0,
    this.runSpacing = 16.0,
    this.padding,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 4,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount;
        if (ScreenSizes.isDesktop(context)) {
          crossAxisCount = desktopColumns ?? tabletColumns ?? mobileColumns ?? 4;
        } else if (ScreenSizes.isTablet(context)) {
          crossAxisCount = tabletColumns ?? mobileColumns ?? 2;
        } else {
          crossAxisCount = mobileColumns ?? 1;
        }

        return GridView.builder(
          padding: padding,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: spacing,
            mainAxisSpacing: runSpacing,
          ),
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
        );
      },
    );
  }
}

class ResponsiveRow extends StatelessWidget {
  final List<Widget> children;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;
  final bool wrapOnMobile;

  const ResponsiveRow({
    Key? key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.wrapOnMobile = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (ScreenSizes.isMobile(context) && wrapOnMobile) {
      return Wrap(
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8.0,
        runSpacing: 8.0,
        children: children,
      );
    }

    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: children,
    );
  }
}

class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  const ResponsiveGrid({
    Key? key,
    required this.children,
    this.spacing = 16,
    this.runSpacing = 16,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = ScreenSizes.getGridColumns(context);
        final itemWidth = (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: runSpacing,
          alignment: WrapAlignment.start,
          children: children.map((child) {
            return SizedBox(
              width: itemWidth,
              child: child,
            );
          }).toList(),
        );
      },
    );
  }
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(
    BuildContext context,
    BoxConstraints constraints,
    DeviceType deviceType,
  ) builder;

  const ResponsiveBuilder({
    Key? key,
    required this.builder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        DeviceType deviceType;
        if (ScreenSizes.isDesktop(context)) {
          deviceType = DeviceType.desktop;
        } else if (ScreenSizes.isTablet(context)) {
          deviceType = DeviceType.tablet;
        } else {
          deviceType = DeviceType.mobile;
        }

        return builder(context, constraints, deviceType);
      },
    );
  }
}

enum DeviceType {
  mobile,
  tablet,
  desktop,
}

class ResponsiveValue<T> {
  final T mobile;
  final T? tablet;
  final T? desktop;

  const ResponsiveValue({
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  T get(BuildContext context) {
    if (ScreenSizes.isDesktop(context)) {
      return desktop ?? tablet ?? mobile;
    }
    if (ScreenSizes.isTablet(context)) {
      return tablet ?? mobile;
    }
    return mobile;
  }
}

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? backgroundColor;
  final double? maxWidth;
  final double? minHeight;
  final BoxDecoration? decoration;
  final bool centerContent;

  const ResponsiveContainer({
    Key? key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.maxWidth,
    this.minHeight,
    this.decoration,
    this.centerContent = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? ScreenSizes.getResponsivePadding(context),
      margin: margin ?? ScreenSizes.getResponsiveMargin(context),
      constraints: BoxConstraints(
        maxWidth: maxWidth ?? ScreenSizes.maxContentWidth,
        minHeight: minHeight ?? 0,
      ),
      decoration: decoration ??
          (backgroundColor != null
              ? BoxDecoration(color: backgroundColor)
              : null),
      child: centerContent ? Center(child: child) : child,
    );
  }
}
