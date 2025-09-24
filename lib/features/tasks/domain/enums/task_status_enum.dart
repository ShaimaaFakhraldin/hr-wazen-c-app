import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

enum TaskStatusEnum {
  pending(value: 'pending'),
  inProgress(value: 'in-progress'),
  completed(value: 'completed'),
  cancelled(value: 'cancelled'),
  other(value: 'other');

  const TaskStatusEnum({required this.value});

  final String value;

  static TaskStatusEnum getTaskStatus(String? status) {
    final value = values.firstWhereOrNull((e) {
      return e.value == status?.toLowerCase();
    });
    return value ?? other;
  }

  String getLocalizedTitle(BuildContext context) {
    switch (this) {
      case pending:
        return 'pending';
      case inProgress:
        return 'In Progress';
      case completed:
        return 'Completed';
      case cancelled:
        return 'Cancelled';
      case other:
        return 'Other';
    }
  }

  String getColor() {
    switch (this) {
      case pending:
        return '#E65100';
      case inProgress:
        return '#3D54AD';
      case completed:
        return '#1B5E20';
      case cancelled:
        return '#B71C1C';
      case other:
        return '#CCCCCC';
    }
  }

  static Map<String, String> getTaskStatusColorMap() {
    return {
      for (final status in TaskStatusEnum.values)
        status.toString(): status.getColor(),
    };
  }
}
