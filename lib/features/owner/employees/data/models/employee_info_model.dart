import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_info_model.freezed.dart';

part 'employee_info_model.g.dart';

@freezed
abstract class EmployeeInfoModel with _$EmployeeInfoModel {
  const factory EmployeeInfoModel({
    int? status,
    EmployeeInfoModelData? data,
  }) = _EmployeeInfoModel;

  factory EmployeeInfoModel.fromJson(Map<String, dynamic> json) =>
      _$EmployeeInfoModelFromJson(json);
}

@freezed
abstract class EmployeeInfoModelData with _$EmployeeInfoModelData {
  const factory EmployeeInfoModelData({
    EmployeeInfoModelDataEmployee? employee,
    EmployeeInfoModelDataAttendance? attendance,
    EmployeeInfoModelDataTasks? tasks,
  }) = _EmployeeInfoModelData;

  factory EmployeeInfoModelData.fromJson(Map<String, dynamic> json) =>
      _$EmployeeInfoModelDataFromJson(json);
}

@freezed
abstract class EmployeeInfoModelDataEmployee with _$EmployeeInfoModelDataEmployee {
  const factory EmployeeInfoModelDataEmployee({
    int? id,
    @JsonKey(name: 'employee_no') dynamic employeeNo,
    @JsonKey(name: 'employee_name_ar') String? employeeNameAr,
    @JsonKey(name: 'employee_name_en') String? employeeNameEn,
    String? phone,
    dynamic email,
    @JsonKey(name: 'employee_image') String? employeeImage,
    @JsonKey(name: 'company_image') String? companyImage,
    @JsonKey(name: 'gross_salary') int? grossSalary,
    @JsonKey(name: 'residence_no') dynamic residenceNo,
    @JsonKey(name: 'civil_no') dynamic civilNo,
    @JsonKey(name: 'nationality_ar') String? nationalityAr,
    @JsonKey(name: 'nationality_en') String? nationalityEn,
    dynamic address,
    @JsonKey(name: 'company_name_ar') String? companyNameAr,
    @JsonKey(name: 'company_name_en') String? companyNameEn,
    @JsonKey(name: 'job_name_ar') String? jobNameAr,
    @JsonKey(name: 'job_name_en') String? jobNameEn,
    @JsonKey(name: 'work_hours') int? workHours,
  }) = _EmployeeInfoModelDataEmployee;

  factory EmployeeInfoModelDataEmployee.fromJson(Map<String, dynamic> json) =>
      _$EmployeeInfoModelDataEmployeeFromJson(json);
}

@freezed
abstract class EmployeeInfoModelDataAttendance with _$EmployeeInfoModelDataAttendance {
  const factory EmployeeInfoModelDataAttendance({
    @JsonKey(name: 'attendance_days') int? attendanceDays,
    @JsonKey(name: 'attendance_percentage') int? attendancePercentage,
    @JsonKey(name: 'absence_days') int? absenceDays,
    @JsonKey(name: 'absence_percentage') int? absencePercentage,
    @JsonKey(name: 'vacation_days') int? vacationDays,
    @JsonKey(name: 'vacation_percentage') int? vacationPercentage,
  }) = _EmployeeInfoModelDataAttendance;

  factory EmployeeInfoModelDataAttendance.fromJson(Map<String, dynamic> json) =>
      _$EmployeeInfoModelDataAttendanceFromJson(json);
}

@freezed
abstract class EmployeeInfoModelDataTasks with _$EmployeeInfoModelDataTasks {
  const factory EmployeeInfoModelDataTasks({
    @JsonKey(name: 'completed_tasks') int? completedTasks,
    @JsonKey(name: 'completed_percentage') int? completedPercentage,
    @JsonKey(name: 'in_progress_tasks') int? inProgressTasks,
    @JsonKey(name: 'in_progress_percentage') int? inProgressPercentage,
    @JsonKey(name: 'not_started_tasks') int? notStartedTasks,
    @JsonKey(name: 'not_started_percentage') int? notStartedPercentage,
  }) = _EmployeeInfoModelDataTasks;

  factory EmployeeInfoModelDataTasks.fromJson(Map<String, dynamic> json) =>
      _$EmployeeInfoModelDataTasksFromJson(json);
}
