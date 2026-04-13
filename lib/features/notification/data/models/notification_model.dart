import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

/// Predefined color palette
const List<Color> colorPalette = [
  Color(0xFF5458F7), // indigo blue
  Color(0xFF00CC99), // teal green
  Color(0xFFEB5757), // red
];

/// Corresponding icons (SVGs) for each color index
final List<String> icons = [
  Assets.svg.anyN.path,
  Assets.svg.approveN.path,
  Assets.svg.cancelN.path,
];

final random = Random();

class StyleNotification {
  StyleNotification({required this.color, required this.iconPath});

  final Color color;
  final String iconPath;
}

@freezed
abstract class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    int? id,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'employee_id') int? employeeId,
    String? title,
    String? body,
    @Default(0) int seen,
    String? screen,
    @JsonKey(name: 'attendance_type') String? attendanceType,
    int? registered,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'created_at_human') String? createdAtHuman,
    String? date,
    String? time,
    int? counter,
    @JsonKey(name: 'registered_status') String? registeredStatus,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  factory NotificationModel.mock() => NotificationModel.fromJson({
    'id': 1001,
    'company_id': 1,
    'employee_id': 200,
    'title': 'Attendance Reminder',
    'body': 'Don’t forget to check in for your morning shift!',
    'seen': 0,
    'screen': 'AttendanceScreen',
    'attendance_type': 'Check-In',
    'registered': 1,
    'created_at': '2025-10-08T07:30:00Z',
    'updated_at': '2025-10-08T07:35:00Z',
    'created_at_human': '5 minutes ago',
    'date': '2025-10-08',
    'time': '07:30 AM',
    'counter': 3,
    'registered_status': 'Pending',
  });

  /// 🧭 Get all unseen notifications (seen == 0)
  static List<NotificationModel> getUnseen(List<NotificationModel> list) {
    return list.where((n) => n.seen == 0).toList();
  }
}

/// ✅ Optional extension to quickly get a random color & icon
extension RandomNotification on NotificationModel {
  StyleNotification randomMock(int index) {
    // Ensure the index is always valid for both lists
    final safeColorIndex = index % colorPalette.length;
    final safeIconIndex = index % icons.length;

    return StyleNotification(
      color: colorPalette[safeColorIndex],
      iconPath: icons[safeIconIndex],
    );
  }
}
