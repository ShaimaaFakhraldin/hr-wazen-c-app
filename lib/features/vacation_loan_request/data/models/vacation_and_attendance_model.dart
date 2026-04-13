import 'package:freezed_annotation/freezed_annotation.dart';

part 'vacation_and_attendance_model.freezed.dart';

part 'vacation_and_attendance_model.g.dart';

@freezed
abstract class VacationAndAttendanceModel with _$VacationAndAttendanceModel {
  const factory VacationAndAttendanceModel({
    int? status,
    VacationAndAttendanceModelData? data,
  }) = _VacationAndAttendanceModel;

  factory VacationAndAttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$VacationAndAttendanceModelFromJson(json);
}

@freezed
abstract class VacationAndAttendanceModelData with _$VacationAndAttendanceModelData {
  const factory VacationAndAttendanceModelData({
    @JsonKey(name: 'vacations_types')
    List<VacationAndAttendanceModelDataVacationsTypes?>? vacationsTypes,
    @JsonKey(name: 'attendance_type')
    List<VacationAndAttendanceModelDataAttendanceType?>? attendanceType,
  }) = _VacationAndAttendanceModelData;

  factory VacationAndAttendanceModelData.fromJson(Map<String, dynamic> json) =>
      _$VacationAndAttendanceModelDataFromJson(json);
}

@freezed
abstract class VacationAndAttendanceModelDataVacationsTypes
    with _$VacationAndAttendanceModelDataVacationsTypes {
  const factory VacationAndAttendanceModelDataVacationsTypes({
    int? id,
    String? name,
  }) = _VacationAndAttendanceModelDataVacationsTypes;

  factory VacationAndAttendanceModelDataVacationsTypes.fromJson(
    Map<String, dynamic> json,
  ) => _$VacationAndAttendanceModelDataVacationsTypesFromJson(json);
}

@freezed
abstract class VacationAndAttendanceModelDataAttendanceType
    with _$VacationAndAttendanceModelDataAttendanceType {
  const factory VacationAndAttendanceModelDataAttendanceType({
    String? id,
    String? name,
  }) = _VacationAndAttendanceModelDataAttendanceType;

  factory VacationAndAttendanceModelDataAttendanceType.fromJson(
    Map<String, dynamic> json,
  ) => _$VacationAndAttendanceModelDataAttendanceTypeFromJson(json);
}
