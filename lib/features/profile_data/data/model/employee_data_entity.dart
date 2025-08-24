import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_data_entity.freezed.dart';

part 'employee_data_entity.g.dart';

@freezed
class EmployeeDataEntity with _$EmployeeDataEntity {
  const factory EmployeeDataEntity({
    int? status,
    EmployeeDataDataEntity? data,
  }) = _EmployeeDataEntity;

  factory EmployeeDataEntity.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDataEntityFromJson(json);
}

@freezed
class EmployeeDataDataEntity with _$EmployeeDataDataEntity {
  const factory EmployeeDataDataEntity({
    @JsonKey(name: 'employee_no') int? employeeNo,
    @JsonKey(name: 'employee_name_ar') String? employeeNameAr,
    @JsonKey(name: 'employee_name_en') String? employeeNameEn,
    @JsonKey(name: 'company_name_ar') String? companyNameAr,
    @JsonKey(name: 'company_name_en') String? companyNameEn,
    @JsonKey(name: 'company_id') int? companyId,
    String? username,
    String? phone,
    String? email,
    @JsonKey(name: 'employee_image') String? employeeImage,
    @JsonKey(name: 'national_id') int? nationalId,
    @JsonKey(name: 'nationality_ar') String? nationalityAr,
    @JsonKey(name: 'nationality_en') String? nationalityEn,
    String? address,
    @JsonKey(name: 'employee_type') String? employeeType,
    @JsonKey(name: 'job_name_ar') String? jobNameAr,
    @JsonKey(name: 'job_name_en') String? jobNameEn,
    @JsonKey(name: 'country_name_ar') String? countryNameAr,
    @JsonKey(name: 'country_name_en') String? countryNameEn,
    @JsonKey(name: 'shift_number') int? shiftNumber,
    @JsonKey(name: 'start_attend_hour_A') int? startAttendHourA,
    @JsonKey(name: 'start_attend_minute_A') int? startAttendMinuteA,
    @JsonKey(name: 'end_attend_hour_A') int? endAttendHourA,
    @JsonKey(name: 'end_attend_minute_A') int? endAttendMinuteA,
    @JsonKey(name: 'start_leave_hour_B') int? startLeaveHourB,
    @JsonKey(name: 'start_leave_minute_B') int? startLeaveMinuteB,
    @JsonKey(name: 'end_leave_hour_B') int? endLeaveHourB,
    @JsonKey(name: 'end_leave_minute_B') int? endLeaveMinuteB,
    @JsonKey(name: 'start_attend_hour_C') int? startAttendHourC,
    @JsonKey(name: 'start_attend_minute_C') int? startAttendMinuteC,
    @JsonKey(name: 'end_attend_hour_C') int? endAttendHourC,
    @JsonKey(name: 'end_attend_minute_C') int? endAttendMinuteC,
    @JsonKey(name: 'start_leave_hour_D') int? startLeaveHourD,
    @JsonKey(name: 'start_leave_minute_D') int? startLeaveMinuteD,
    @JsonKey(name: 'end_leave_hour_D') int? endLeaveHourD,
    @JsonKey(name: 'end_leave_minute_D') int? endLeaveMinuteD,
    @JsonKey(name: 'emp_type') int? empType,
    @JsonKey(name: 'allow_breaks') int? allowBreaks,
    @JsonKey(name: 'allow_fingerprint_verification')
    int? allowFingerprintVerification,
  }) = _EmployeeDataDataEntity;

  factory EmployeeDataDataEntity.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDataDataEntityFromJson(json);
}
