import 'package:flutter/material.dart';

class AppElevation {
  // مستويات الارتفاع الأساسية
  static const double zero = 0.0;
  static const double xs = 1.0;
  static const double sm = 2.0;
  static const double md = 4.0;
  static const double lg = 8.0;
  static const double xl = 16.0;
  static const double xxl = 24.0;

  // مستويات الارتفاع للعناصر الشائعة
  static const double button = 2.0;
  static const double card = 4.0;
  static const double dialog = 24.0;
  static const double drawer = 16.0;
  static const double menu = 8.0;
  static const double popupMenu = 8.0;
  static const double snackbar = 6.0;
  static const double bottomSheet = 16.0;
  static const double fab = 6.0;
  static const double submenu = 4.0;
  static const double appBar = 4.0;
  static const double navDrawer = 16.0;
  static const double bottomNav = 8.0;
  static const double modal = 24.0;
  static const double tooltip = 4.0;
  static const double raisedButton = 8.0;
  static const double floatingActionButton = 6.0;

  // مستويات الارتفاع للحالات المختلفة
  static const double pressed = 8.0;
  static const double focused = 4.0;
  static const double hovered = 4.0;
  static const double selected = 8.0;
  static const double dragged = 16.0;

  // دوال مساعدة للحصول على الظل المناسب
  static List<BoxShadow> getShadow(double elevation) {
    return [
      BoxShadow(
        color: Colors.black.withAlpha(20),
        offset: Offset(0, elevation),
        blurRadius: elevation * 2,
        spreadRadius: elevation * 0.2,
      ),
    ];
  }

  // دوال مساعدة للحصول على الظل المناسب للعناصر المختلفة
  static List<BoxShadow> getButtonShadow() => getShadow(button);
  static List<BoxShadow> getCardShadow() => getShadow(card);
  static List<BoxShadow> getDialogShadow() => getShadow(dialog);
  static List<BoxShadow> getDrawerShadow() => getShadow(drawer);
  static List<BoxShadow> getMenuShadow() => getShadow(menu);
  static List<BoxShadow> getPopupMenuShadow() => getShadow(popupMenu);
  static List<BoxShadow> getSnackbarShadow() => getShadow(snackbar);
  static List<BoxShadow> getBottomSheetShadow() => getShadow(bottomSheet);
  static List<BoxShadow> getFabShadow() => getShadow(fab);
  static List<BoxShadow> getSubmenuShadow() => getShadow(submenu);
  static List<BoxShadow> getAppBarShadow() => getShadow(appBar);
  static List<BoxShadow> getNavDrawerShadow() => getShadow(navDrawer);
  static List<BoxShadow> getBottomNavShadow() => getShadow(bottomNav);
  static List<BoxShadow> getModalShadow() => getShadow(modal);
  static List<BoxShadow> getTooltipShadow() => getShadow(tooltip);
  static List<BoxShadow> getRaisedButtonShadow() => getShadow(raisedButton);
  static List<BoxShadow> getFloatingActionButtonShadow() => getShadow(floatingActionButton);

  // دوال مساعدة للحصول على الظل المناسب للحالات المختلفة
  static List<BoxShadow> getPressedShadow() => getShadow(pressed);
  static List<BoxShadow> getFocusedShadow() => getShadow(focused);
  static List<BoxShadow> getHoveredShadow() => getShadow(hovered);
  static List<BoxShadow> getSelectedShadow() => getShadow(selected);
  static List<BoxShadow> getDraggedShadow() => getShadow(dragged);
}
