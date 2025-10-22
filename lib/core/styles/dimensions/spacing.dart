import 'package:flutter/material.dart';

class AppSpacing {
  // المسافات الأساسية
  static const double zero = 0.0;
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double xxxl = 64.0;

  // الهوامش الأساسية
  static const EdgeInsets marginZero = EdgeInsets.zero;
  static const EdgeInsets marginXs = EdgeInsets.all(xs);
  static const EdgeInsets marginSm = EdgeInsets.all(sm);
  static const EdgeInsets marginMd = EdgeInsets.all(md);
  static const EdgeInsets marginLg = EdgeInsets.all(lg);
  static const EdgeInsets marginXl = EdgeInsets.all(xl);
  static const EdgeInsets marginXxl = EdgeInsets.all(xxl);
  static const EdgeInsets marginXxxl = EdgeInsets.all(xxxl);

  // الحشو الأساسي
  static const EdgeInsets paddingZero = EdgeInsets.zero;
  static const EdgeInsets paddingXs = EdgeInsets.all(xs);
  static const EdgeInsets paddingSm = EdgeInsets.all(sm);
  static const EdgeInsets paddingMd = EdgeInsets.all(md);
  static const EdgeInsets paddingLg = EdgeInsets.all(lg);
  static const EdgeInsets paddingXl = EdgeInsets.all(xl);
  static const EdgeInsets paddingXxl = EdgeInsets.all(xxl);
  static const EdgeInsets paddingXxxl = EdgeInsets.all(xxxl);

  // الهوامش الأفقية
  static const EdgeInsets marginHorizontalXs = EdgeInsets.symmetric(horizontal: xs);
  static const EdgeInsets marginHorizontalSm = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets marginHorizontalMd = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets marginHorizontalLg = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets marginHorizontalXl = EdgeInsets.symmetric(horizontal: xl);
  static const EdgeInsets marginHorizontalXxl = EdgeInsets.symmetric(horizontal: xxl);
  static const EdgeInsets marginHorizontalXxxl = EdgeInsets.symmetric(horizontal: xxxl);

  // الهوامش الرأسية
  static const EdgeInsets marginVerticalXs = EdgeInsets.symmetric(vertical: xs);
  static const EdgeInsets marginVerticalSm = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets marginVerticalMd = EdgeInsets.symmetric(vertical: md);
  static const EdgeInsets marginVerticalLg = EdgeInsets.symmetric(vertical: lg);
  static const EdgeInsets marginVerticalXl = EdgeInsets.symmetric(vertical: xl);
  static const EdgeInsets marginVerticalXxl = EdgeInsets.symmetric(vertical: xxl);
  static const EdgeInsets marginVerticalXxxl = EdgeInsets.symmetric(vertical: xxxl);

  // الحشو الأفقي
  static const EdgeInsets paddingHorizontalXs = EdgeInsets.symmetric(horizontal: xs);
  static const EdgeInsets paddingHorizontalSm = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets paddingHorizontalMd = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets paddingHorizontalLg = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets paddingHorizontalXl = EdgeInsets.symmetric(horizontal: xl);
  static const EdgeInsets paddingHorizontalXxl = EdgeInsets.symmetric(horizontal: xxl);
  static const EdgeInsets paddingHorizontalXxxl = EdgeInsets.symmetric(horizontal: xxxl);

  // الحشو الرأسي
  static const EdgeInsets paddingVerticalXs = EdgeInsets.symmetric(vertical: xs);
  static const EdgeInsets paddingVerticalSm = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets paddingVerticalMd = EdgeInsets.symmetric(vertical: md);
  static const EdgeInsets paddingVerticalLg = EdgeInsets.symmetric(vertical: lg);
  static const EdgeInsets paddingVerticalXl = EdgeInsets.symmetric(vertical: xl);
  static const EdgeInsets paddingVerticalXxl = EdgeInsets.symmetric(vertical: xxl);
  static const EdgeInsets paddingVerticalXxxl = EdgeInsets.symmetric(vertical: xxxl);

  // المسافات بين العناصر
  static const double gapXs = xs;
  static const double gapSm = sm;
  static const double gapMd = md;
  static const double gapLg = lg;
  static const double gapXl = xl;
  static const double gapXxl = xxl;
  static const double gapXxxl = xxxl;

  // المسافات للعناصر الشائعة
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets cardPadding = EdgeInsets.all(md);
  static const EdgeInsets dialogPadding = EdgeInsets.all(md);
  static const EdgeInsets listTilePadding = EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets appBarPadding = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets tabBarPadding = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets bottomNavPadding = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets drawerPadding = EdgeInsets.zero;
  static const EdgeInsets modalPadding = EdgeInsets.all(md);
  static const EdgeInsets bottomSheetPadding = EdgeInsets.all(md);
  static const EdgeInsets snackBarPadding = EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets tooltipPadding = EdgeInsets.symmetric(horizontal: sm, vertical: xs);
  static const EdgeInsets chipPadding = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets badgePadding = EdgeInsets.symmetric(horizontal: xs);
  static const EdgeInsets inputPadding = EdgeInsets.symmetric(horizontal: sm, vertical: sm);
  static const EdgeInsets menuPadding = EdgeInsets.symmetric(vertical: xs);
  static const EdgeInsets menuItemPadding = EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets dropdownPadding = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets expansionTilePadding = EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets stepperPadding = EdgeInsets.all(md);
  static const EdgeInsets datePickerPadding = EdgeInsets.all(md);
  static const EdgeInsets timePickerPadding = EdgeInsets.all(md);
  static const EdgeInsets calendarPadding = EdgeInsets.all(md);
  static const EdgeInsets searchBarPadding = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets filterChipPadding = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets segmentedButtonPadding = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets switchPadding = EdgeInsets.zero;
  static const EdgeInsets checkboxPadding = EdgeInsets.zero;
  static const EdgeInsets radioPadding = EdgeInsets.zero;
  static const EdgeInsets sliderPadding = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets rangeSliderPadding = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets progressPadding = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets ratingPadding = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets imagePadding = EdgeInsets.zero;
  static const EdgeInsets videoPadding = EdgeInsets.zero;
  static const EdgeInsets audioPadding = EdgeInsets.zero;
  static const EdgeInsets mapPadding = EdgeInsets.zero;
  static const EdgeInsets chartPadding = EdgeInsets.all(md);
  static const EdgeInsets graphPadding = EdgeInsets.all(md);
  static const EdgeInsets tablePadding = EdgeInsets.all(sm);
  static const EdgeInsets gridPadding = EdgeInsets.all(sm);
  static const EdgeInsets listPadding = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets carouselPadding = EdgeInsets.zero;
  static const EdgeInsets bannerPadding = EdgeInsets.all(md);
  static const EdgeInsets headerPadding = EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets footerPadding = EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets sectionPadding = EdgeInsets.all(md);
  static const EdgeInsets containerPadding = EdgeInsets.zero;
  static const EdgeInsets boxPadding = EdgeInsets.zero;
  static const EdgeInsets panelPadding = EdgeInsets.all(md);
  static const EdgeInsets popupPadding = EdgeInsets.all(md);

  // دوال مساعدة للحصول على المسافات المخصصة
  static EdgeInsets symmetric({double horizontal = 0, double vertical = 0}) {
    return EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical);
  }

  static EdgeInsets only({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    return EdgeInsets.only(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
    );
  }

  static EdgeInsets all(double value) {
    return EdgeInsets.all(value);
  }

  static EdgeInsets fromLTRB(double left, double top, double right, double bottom) {
    return EdgeInsets.fromLTRB(left, top, right, bottom);
  }
} 
