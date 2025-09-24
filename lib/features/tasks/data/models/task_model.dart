import 'package:flutter/material.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';

/// Enum representing the status of a task
enum TaskStatus { pending, inProgress, done }

/// Extension to get localized text for TaskStatus
extension TaskStatusExtension on TaskStatus {
  String getLocalizedText(BuildContext context) {
    switch (this) {
      case TaskStatus.pending:
        return 'في الانتظار';
      case TaskStatus.inProgress:
        return 'قيد التنفيذ';
      case TaskStatus.done:
        return 'مكتمل';
    }
  }

  Color getColor() {
    switch (this) {
      case TaskStatus.pending:
        return const Color(0xFFFF9800);
      case TaskStatus.inProgress:
        return const Color(0xFF2196F3);
      case TaskStatus.done:
        return const Color(0xFF4CAF50);
    }
  }
}

/// Model representing a task
class TaskModel {
  const TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.startTime,
    required this.endTime,
    required this.date,
    this.hasAttachment = false,
    this.canAdd = false,
    this.assignedUsers = const [],
  });
  final String id;
  final String title;
  final String description;
  final TaskStatusEnum status;
  final DateTime startTime;
  final DateTime endTime;
  final DateTime date;
  final bool hasAttachment;
  final bool canAdd;
  final List<AvatarModel> assignedUsers;

  /// Create a copy of this task with updated fields
  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    TaskStatusEnum? status,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? date,
    bool? hasAttachment,
    bool? canAdd,
    List<AvatarModel>? assignedUsers,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      canAdd: canAdd ?? this.canAdd,
      date: date ?? this.date,
      hasAttachment: hasAttachment ?? this.hasAttachment,
      assignedUsers: assignedUsers ?? this.assignedUsers,
    );
  }

  /// Get formatted time range string
  String getTimeRange() {
    final startHour = startTime.hour.toString().padLeft(2, '0');
    final startMinute = startTime.minute.toString().padLeft(2, '0');
    final endHour = endTime.hour.toString().padLeft(2, '0');
    final endMinute = endTime.minute.toString().padLeft(2, '0');

    return '$startHour:$startMinute - $endHour:$endMinute';
  }

  /// Get formatted time range
  String get timeRange {
    final startTimeFormatted = _formatTime(startTime);
    final endTimeFormatted = _formatTime(endTime);
    return '$startTimeFormatted - $endTimeFormatted';
  }

  /// Format time to AM/PM format
  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskModel &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.status == status &&
        other.startTime == startTime &&
        other.endTime == endTime &&
        other.date == date &&
        other.hasAttachment == hasAttachment;
  }

  @override
  String toString() {
    return 'TaskModel(id: $id, title: $title, status: $status, date: $date)';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status.toString(),
      // Convert enum to string
      'startTime': startTime.toIso8601String(),
      // Convert DateTime to ISO 8601 string
      'endTime': endTime.toIso8601String(),
      'date': date.toIso8601String(),
      'hasAttachment': hasAttachment,
      'canAdd': canAdd,
      'assignedUsers': assignedUsers.map((e) => e.toMap()).toList(),
      // Assuming AvatarModel also has a toMap method
    };
  }
}
