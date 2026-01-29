// lib/features/tasks/domain/enums/task_priority_enum.dart

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

enum TaskPriorityEnum {
  low(valueEn: 'low', valueAr: 'منخفض'),
  normal(valueEn: 'normal', valueAr: 'عادي'),
  medium(valueEn: 'medium', valueAr: 'متوسط'),
  high(valueEn: 'high', valueAr: 'مرتفع'),
  critical(valueEn: 'critical', valueAr: 'حرج');

  const TaskPriorityEnum({
    required this.valueEn,
    required this.valueAr,
  });

  final String valueEn;
  final String valueAr;

  static TaskPriorityEnum getTaskPriority(String? priority) {
    if (priority == null || priority.isEmpty) return low;

    // Check both English and Arabic values to find a match
    return values.firstWhere(
          (e) => e.valueEn.toLowerCase() == priority.toLowerCase() ||
          e.valueAr == priority,
      orElse: () => low,
    );
  }

  /// Returns the localized title based on the context's current locale
  String getLocalizedTitle(BuildContext context) {
    return context.isArabic ? valueAr : valueEn;
  }
}
