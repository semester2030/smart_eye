import 'package:flutter/material.dart';

class AppBorderRadius {
  // أنصاف أقطار الحواف الأساسية
  static const BorderRadius zero = BorderRadius.zero;
  static const BorderRadius xs = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius sm = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius md = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius lg = BorderRadius.all(Radius.circular(24.0));
  static const BorderRadius xl = BorderRadius.all(Radius.circular(32.0));
  static const BorderRadius xxl = BorderRadius.all(Radius.circular(48.0));
  static const BorderRadius xxxl = BorderRadius.all(Radius.circular(64.0));

  // أنصاف أقطار الحواف المخصصة
  static BorderRadius custom(double radius) => BorderRadius.all(Radius.circular(radius));
  static BorderRadius customOnly({
    double topLeft = 0,
    double topRight = 0,
    double bottomLeft = 0,
    double bottomRight = 0,
  }) {
    return BorderRadius.only(
      topLeft: Radius.circular(topLeft),
      topRight: Radius.circular(topRight),
      bottomLeft: Radius.circular(bottomLeft),
      bottomRight: Radius.circular(bottomRight),
    );
  }

  // أنصاف أقطار الحواف للعناصر الشائعة
  static const BorderRadius button = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius card = BorderRadius.all(Radius.circular(12.0));
  static const BorderRadius input = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius chip = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius avatar = BorderRadius.all(Radius.circular(20.0));
  static const BorderRadius badge = BorderRadius.all(Radius.circular(10.0));
  static const BorderRadius dialog = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius bottomSheet = BorderRadius.only(
    topLeft: Radius.circular(16.0),
    topRight: Radius.circular(16.0),
  );
  static const BorderRadius modal = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius snackbar = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tooltip = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius menu = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius dropdown = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tab = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius stepper = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius expansionPanel = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius listTile = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius gridTile = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius carousel = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius banner = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius progress = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius slider = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius switch_ = BorderRadius.all(Radius.circular(12.0));
  static const BorderRadius checkbox = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius radio = BorderRadius.all(Radius.circular(12.0));
  static const BorderRadius datePicker = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius timePicker = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius calendar = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius rating = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius search = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius filter = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius sort = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius pagination = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius navigation = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius breadcrumb = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius step = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius wizard = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius form = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius field = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius group = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius section = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius container = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius box = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius panel = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius drawer = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius modalBottomSheet = BorderRadius.only(
    topLeft: Radius.circular(16.0),
    topRight: Radius.circular(16.0),
  );
  static const BorderRadius sideSheet = BorderRadius.only(
    topLeft: Radius.circular(16.0),
    bottomLeft: Radius.circular(16.0),
  );
  static const BorderRadius popup = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tooltipArrow = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius menuItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius dropdownItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius contextMenuItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius actionSheetItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius bottomSheetItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius sideSheetItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius navigationRailItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius navigationDrawerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius navigationBarItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tabItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius stepperItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius wizardItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius formItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius inputItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius buttonItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius iconItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius avatarItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius badgeItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius progressIndicatorItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius snackBarItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tooltipItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius menuItemItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tabItemItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius expansionPanelItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius stepperItemItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius dialogItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius bottomSheetItemItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius modalBottomSheetItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius searchBarItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius filterChipItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius segmentedButtonItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius switchItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius checkboxItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius radioItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius sliderItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius rangeSliderItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius datePickerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius timePickerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius calendarItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius ratingBarItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius progressBarItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius circularProgressItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius linearProgressItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius refreshIndicatorItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius shimmerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius skeletonItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius loadingIndicatorItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius errorWidgetItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius emptyStateItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius placeholderItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius imagePlaceholderItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius videoPlaceholderItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius audioPlayerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius videoPlayerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius mapItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius chartItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius graphItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tableItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius gridItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius listItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius carouselItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius bannerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius cardItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius tileItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius headerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius footerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius sectionItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius containerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius boxItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius panelItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius drawerItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius modalItem = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius popupItem = BorderRadius.all(Radius.circular(8.0));
}
