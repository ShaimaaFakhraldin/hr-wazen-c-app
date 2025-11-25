import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendence_rate_model.freezed.dart';

part 'attendence_rate_model.g.dart';

@freezed
class AttendenceRateModel with _$AttendenceRateModel {
  const factory AttendenceRateModel({
    int? status,
    AttendenceRateModelData? data,
  }) = _AttendenceRateModel;

  factory AttendenceRateModel.fromJson(Map<String, dynamic> json) =>
      _$AttendenceRateModelFromJson(json);
}

@freezed
class AttendenceRateModelData with _$AttendenceRateModelData {
  const factory AttendenceRateModelData({
    @JsonKey(name: 'active_employees_count') int? activeEmployeesCount,
    @JsonKey(name: 'absent_count') int? absentCount,
    @JsonKey(name: 'vacation_count') int? vacationCount,
  }) = _AttendenceRateModelData;

  factory AttendenceRateModelData.fromJson(Map<String, dynamic> json) =>
      _$AttendenceRateModelDataFromJson(json);
}
