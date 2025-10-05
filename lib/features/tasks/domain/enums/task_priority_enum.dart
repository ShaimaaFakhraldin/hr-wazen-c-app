// lib/features/tasks/domain/enums/task_priority_enum.dart

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

// low,normal,medium,high,critical
enum TaskPriorityEnum {
  low(value: 'low'),
  normal(value: 'normal'),
  medium(value: 'medium'),
  high(value: 'high'),
  critical(value: 'critical');

  const TaskPriorityEnum({required this.value});

  final String value;

  static TaskPriorityEnum getTaskPriority(String? priority) {
    final value = values.firstWhereOrNull((e) {
      return e.value == priority?.toLowerCase();
    });
    return value ?? low;
  }

  String getLocalizedTitle(BuildContext context) {
    switch (this) {
      case low:
        return 'Low';
      case medium:
        return 'Medium';
      case high:
        return 'High';
      case critical:
        return 'Critical';
      case normal:
        return 'Normal';
    }
  }
}
