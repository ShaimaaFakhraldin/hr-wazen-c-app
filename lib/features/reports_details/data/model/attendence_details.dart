import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';

part 'attendence_details.freezed.dart';

part 'attendence_details.g.dart';

@freezed
abstract class AttendenceDetails with _$AttendenceDetails {
  const factory AttendenceDetails({
    int? status,
    @Default([]) List<AttendenceDetailsData> data,
  }) = _AttendenceDetails;

  factory AttendenceDetails.fromJson(Map<String, dynamic> json) =>
      _$AttendenceDetailsFromJson(json);
}

@freezed
abstract class AttendenceDetailsData with _$AttendenceDetailsData {
  const factory AttendenceDetailsData({
    @JsonKey(name: 'attend_and_departure') int? attendAndDeparture,
    @JsonKey(name: 'attendance_count') int? attendanceCount,
    @Default([]) List<AttendenceDetailsDataAttendance> attendance,
  }) = _AttendenceDetailsData;

  factory AttendenceDetailsData.fromJson(Map<String, dynamic> json) =>
      _$AttendenceDetailsDataFromJson(json);

  static List<Map<String, dynamic>> getEventsMap(
      List<AttendenceDetailsData> permissionModel) {
    final eventsList = <Map<String, dynamic>>[];

    if (permissionModel.isEmpty) return eventsList; // safe check

    final firstItem = permissionModel.first;

    if (firstItem.attendance != null) {
      for (final task in firstItem.attendance) {
        eventsList.add(task.toJson());
      }
    }

    return eventsList;
  }

  static List<Color> getStatusColorList() {
    return AppColors.eventColors;
  }

}

@freezed
abstract class AttendenceDetailsDataAttendance with _$AttendenceDetailsDataAttendance {
  const factory AttendenceDetailsDataAttendance({
    String? date,
    @JsonKey(name: 'time_A') String? timeA,
    @JsonKey(name: 'breaks_first_period')
    @Default([]) List<AttendenceDetailsDataAttendanceBreaksFirstPeriod> breaksFirstPeriod,
    @JsonKey(name: 'time_B') String? timeB,
    @JsonKey(name: 'time_C') String? timeC,
    @JsonKey(name: 'breaks_second_period')
    @Default([]) List<AttendenceDetailsDataAttendanceBreaksSecondPeriod>
    breaksSecondPeriod,
    @JsonKey(name: 'time_D') String? timeD,
  }) = _AttendenceDetailsDataAttendance;

  factory AttendenceDetailsDataAttendance.fromJson(Map<String, dynamic> json) =>
      _$AttendenceDetailsDataAttendanceFromJson(json);
}

@freezed
abstract class AttendenceDetailsDataAttendanceBreaksFirstPeriod
    with _$AttendenceDetailsDataAttendanceBreaksFirstPeriod {
  const factory AttendenceDetailsDataAttendanceBreaksFirstPeriod({
    String? start,
    String? end,
  }) = _AttendenceDetailsDataAttendanceBreaksFirstPeriod;

  factory AttendenceDetailsDataAttendanceBreaksFirstPeriod.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendenceDetailsDataAttendanceBreaksFirstPeriodFromJson(json);
}

@freezed
abstract class AttendenceDetailsDataAttendanceBreaksSecondPeriod
    with _$AttendenceDetailsDataAttendanceBreaksSecondPeriod {
  const factory AttendenceDetailsDataAttendanceBreaksSecondPeriod({
    String? start,
    String? end,
  }) = _AttendenceDetailsDataAttendanceBreaksSecondPeriod;

  factory AttendenceDetailsDataAttendanceBreaksSecondPeriod.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendenceDetailsDataAttendanceBreaksSecondPeriodFromJson(json);
}
