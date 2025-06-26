import 'package:flutter/material.dart';

extension BottomSheet on BuildContext {
  void showBottomSheet(Widget child) {
    showModalBottomSheet<void>(
      context: this,
      //showDragHandle: true,
      builder: (_) {
        return child;
      },
    );
  }
}
