import 'package:flutter/material.dart';

class ShiftData {
  const ShiftData({
    required this.title,
    required this.time,
    required this.isCurrent,
    required this.function,
  });

  final String title;
  final String time;
  final bool isCurrent;
  final Future<void> Function() function;
}
