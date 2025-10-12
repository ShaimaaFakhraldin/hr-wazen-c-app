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

  /// Returns the matching [TaskPriorityEnum] from English or Arabic text.
  static TaskPriorityEnum getTaskPriority(String? priority) {
    if (priority == null || priority.isEmpty) return low;

    if (priority.isArabic) {
      final value = values.firstWhereOrNull(
        (e) => e.valueAr == priority,
      );
      return value ?? low;
    } else {
      final value = values.firstWhereOrNull(
        (e) => e.valueEn.toLowerCase() == priority.toLowerCase(),
      );
      return value ?? low;
    }
  }

  /// Returns the localized display title.
  String getLocalizedTitle(BuildContext context) {
    switch (this) {
      case low:
        return 'Low';
      case normal:
        return 'Normal';
      case medium:
        return 'Medium';
      case high:
        return 'High';
      case critical:
        return 'Critical';
    }
  }
}
