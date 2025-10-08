import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';

part 'notification_model.g.dart';

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    int? id,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'isSeen') @Default(false) bool isSeen,
    @JsonKey(name: 'employee_id') int? employeeId,
    String? title,
    String? body,
    int? seen,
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

  /// 🧪 Mock notification data for testing & UI demos.
  factory NotificationModel.mock() => NotificationModel.fromJson({
    'id': 1001,
    'company_id': 1,
    'isSeen': false,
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
}
