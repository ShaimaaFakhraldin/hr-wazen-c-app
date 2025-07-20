import 'package:flutter/material.dart';

extension BottomSheet on BuildContext {
  void showBottomSheet(Widget child) {
    showModalBottomSheet<void>(
      context: this,
      isScrollControlled: true,
      //showDragHandle: true,
      builder: (_) {
        return child;
      },
    );
  }
}
