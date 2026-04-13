import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_employees_entity.freezed.dart';

part 'owner_employees_entity.g.dart';

@freezed
abstract class OwnerEmployeesEntity with _$OwnerEmployeesEntity {
  const factory OwnerEmployeesEntity({
    int? status,
    OwnerEmployeesEntityData? data,
  }) = _OwnerEmployeesEntity;

  factory OwnerEmployeesEntity.fromJson(Map<String, dynamic> json) =>
      _$OwnerEmployeesEntityFromJson(json);
}

@freezed
abstract class OwnerEmployeesEntityData with _$OwnerEmployeesEntityData {
  const factory OwnerEmployeesEntityData({
   @Default([]) List<OwnerEmployeesEntityDataEmployees> employees,
    @JsonKey(name: 'employees_count') int? employeesCount,
    @JsonKey(name: 'active_employees_count') int? activeEmployeesCount,
    @JsonKey(name: 'attendance_percentage') int? attendancePercentage,
  }) = _OwnerEmployeesEntityData;

  factory OwnerEmployeesEntityData.fromJson(Map<String, dynamic> json) =>
      _$OwnerEmployeesEntityDataFromJson(json);
}

@freezed
abstract class OwnerEmployeesEntityDataEmployees
    with _$OwnerEmployeesEntityDataEmployees {
  const factory OwnerEmployeesEntityDataEmployees({
    int? id,
    @JsonKey(name: 'Emp_No') int? EmpNo,
    @JsonKey(name: 'employee_name') String? employeeName,
    @JsonKey(name: 'Job_No') int? JobNo,
    @JsonKey(name: 'employee_image') String? employeeImage,
    OwnerEmployeesEntityDataEmployeesJob? job,
    OwnerEmployeesEntityDataEmployeesFinancial? financial,
  }) = _OwnerEmployeesEntityDataEmployees;

  factory OwnerEmployeesEntityDataEmployees.fromJson(
    Map<String, dynamic> json,
  ) => _$OwnerEmployeesEntityDataEmployeesFromJson(json);
}

@freezed
abstract class OwnerEmployeesEntityDataEmployeesJob
    with _$OwnerEmployeesEntityDataEmployeesJob {
  const factory OwnerEmployeesEntityDataEmployeesJob({
    @JsonKey(name: 'Job_No') int? JobNo,
    @JsonKey(name: 'name_ar') String? nameAr,
    @JsonKey(name: 'name_en') String? nameEn,
  }) = _OwnerEmployeesEntityDataEmployeesJob;

  factory OwnerEmployeesEntityDataEmployeesJob.fromJson(
    Map<String, dynamic> json,
  ) => _$OwnerEmployeesEntityDataEmployeesJobFromJson(json);
}

@freezed
abstract class OwnerEmployeesEntityDataEmployeesFinancial
    with _$OwnerEmployeesEntityDataEmployeesFinancial {
  const factory OwnerEmployeesEntityDataEmployeesFinancial({
    @JsonKey(name: 'ID_No') int? IDNo,
    @JsonKey(name: 'Emp_No') int? EmpNo,
    @JsonKey(name: 'EmployeeImg') String? EmployeeImg,
  }) = _OwnerEmployeesEntityDataEmployeesFinancial;

  factory OwnerEmployeesEntityDataEmployeesFinancial.fromJson(
    Map<String, dynamic> json,
  ) => _$OwnerEmployeesEntityDataEmployeesFinancialFromJson(json);
}
