import 'package:flutter/material.dart';

extension BottomSheetExtension on BuildContext {
  void openBottomSheet({
    required Widget child,
    bool useSafeArea = true,
    bool isScrollControlled = false,
    bool enableDrag = true,
    bool isDismissible = true,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    Color? barrierColor,
  }) {
    showModalBottomSheet<void>(
      context: this,
      useSafeArea: useSafeArea,
      isScrollControlled: isScrollControlled,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      barrierColor: barrierColor,
      enableDrag: enableDrag,
      isDismissible: isDismissible,
      builder: (BuildContext context) => child,
    ).then((value) {});
  }
}
