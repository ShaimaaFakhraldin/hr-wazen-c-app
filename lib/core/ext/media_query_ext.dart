import 'package:flutter/material.dart';

extension MediaQueryExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;

  double get screenHeight => MediaQuery.of(this).size.height;

  double get statusBarHeight => MediaQuery.of(this).padding.top;

  double get bottomBarHeight => MediaQuery.of(this).padding.bottom;

  double get safeAreaHeight => screenHeight - statusBarHeight - bottomBarHeight;

  double get safeAreaWidth => screenWidth;

  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  // Responsive breakpoints
  bool get isMobile => screenWidth <= 600;
  bool get isTablet => screenWidth > 600 && screenWidth <= 1200;
  bool get isDesktop => screenWidth > 1200;
}
