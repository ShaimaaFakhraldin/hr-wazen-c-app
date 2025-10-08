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
}
