import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendence_rate_model.freezed.dart';

part 'attendence_rate_model.g.dart';

@freezed
abstract class AttendenceRateModel with _$AttendenceRateModel {
  const factory AttendenceRateModel({
    int? status,
    AttendenceRateModelData? data,
  }) = _AttendenceRateModel;

  factory AttendenceRateModel.fromJson(Map<String, dynamic> json) =>
      _$AttendenceRateModelFromJson(json);
}

@freezed
abstract class AttendenceRateModelData with _$AttendenceRateModelData {
  const factory AttendenceRateModelData({
    @JsonKey(name: 'active_employees_count') int? activeEmployeesCount,
    @JsonKey(name: 'attendance_percentage') int? attendancePercentage,
    @JsonKey(name: 'absent_count') int? absentCount,
    @JsonKey(name: 'absent_percentage') int? absentPercentage,
    @JsonKey(name: 'vacation_count') int? vacationCount,
    @JsonKey(name: 'vacation_percentage') int? vacationPercentage,
  }) = _AttendenceRateModelData;

  factory AttendenceRateModelData.fromJson(Map<String, dynamic> json) =>
      _$AttendenceRateModelDataFromJson(json);
}
