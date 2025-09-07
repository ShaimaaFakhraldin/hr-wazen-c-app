// lib/features/tasks/domain/enums/task_priority_enum.dart

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

enum TaskPriorityEnum {
  low(value: 'low'),
  medium(value: 'medium'),
  high(value: 'high'),
  urgent(value: 'urgent'),
  other(value: 'other');

  const TaskPriorityEnum({required this.value});

  final String value;

  static TaskPriorityEnum getTaskPriority(String? priority) {
    final value = values.firstWhereOrNull((e) {
      return e.value == priority?.toLowerCase();
    });
    return value ?? other;
  }

  String getLocalizedTitle(BuildContext context) {
    switch (this) {
      case low:
        return 'Low';
      case medium:
        return 'Medium';
      case high:
        return 'High';
      case urgent:
        return 'Urgent';
      case other:
        return 'Other';
    }
  }
}
