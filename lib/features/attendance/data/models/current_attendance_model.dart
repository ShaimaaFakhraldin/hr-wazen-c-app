import 'package:freezed_annotation/freezed_annotation.dart';

part 'current_attendance_model.freezed.dart';

part 'current_attendance_model.g.dart';

@freezed
abstract class CurrentAttendanceModel with _$CurrentAttendanceModel {
  const factory CurrentAttendanceModel({
    @JsonKey(name: 'date') @Default('') String date,
    @JsonKey(name: 'shift_no') @Default(0) int shiftNo,
    @JsonKey(name: 'allow_breaks') @Default(0) int allowBreaks,
    @JsonKey(name: 'allow_fingerprint_verification')
    @Default(0)
    int allowFingerprintVerification,
    @JsonKey(name: 'allow_fingerprint_overtime')
    @Default(0)
    int allowFingerprintOvertime,
    @JsonKey(name: 'group_name') String? groupName,
    @JsonKey(name: 'start_time_A') String? startTimeA,
    @JsonKey(name: 'end_time_A') String? endTimeA,
    @JsonKey(name: 'time_A') String? timeA,
    @JsonKey(name: 'breaks_first_period')
    @Default([])
    List<BreaksPeriodModel> breaksFirstPeriod,
    @JsonKey(name: 'start_time_B') String? startTimeB,
    @JsonKey(name: 'end_time_B') String? endTimeB,
    @JsonKey(name: 'time_B') String? timeB,
    @JsonKey(name: 'start_time_C') String? startTimeC,
    @JsonKey(name: 'end_time_C') String? endTimeC,
    @JsonKey(name: 'time_C') String? timeC,
    @JsonKey(name: 'breaks_second_period')
    @Default([])
    List<BreaksPeriodModel> breaksSecondPeriod,
    @JsonKey(name: 'start_time_D') String? startTimeD,
    @JsonKey(name: 'end_time_D') String? endTimeD,
    @JsonKey(name: 'time_D') String? timeD,
    @JsonKey(name: 'start_overtime') String? startOvertime,
    @JsonKey(name: 'end_overtime') String? endOvertime,
    @JsonKey(name: 'overtime_hours_minutes') String? overtimeHoursMinutes,
    @JsonKey(name: 'current_time') String? currentTime,
    @JsonKey(name: 'current_time_name') String? currentTimeName,
  }) = _CurrentAttendanceModel;

  factory CurrentAttendanceModel.fromJson(Map<String, Object?> json) =>
      _$CurrentAttendanceModelFromJson(json);
}

@freezed
abstract class BreaksPeriodModel with _$BreaksPeriodModel {
  const factory BreaksPeriodModel({
    @JsonKey(name: 'start') String? start,
    @JsonKey(name: 'end') String? end,
  }) = _BreaksPeriodModel;

  factory BreaksPeriodModel.fromJson(Map<String, Object?> json) =>
      _$BreaksPeriodModelFromJson(json);
}
// A -B -C
/// ----------------------------------------------------------------
/// EXTENSIONS (BEST PRACTICE)
//  - isCurrent()
//  - getJsonKeyName() → auto-resolves JSON keys from generated code
/// ----------------------------------------------------------------
extension CurrentAttendanceExtensions on CurrentAttendanceModel {
  bool isCurrent(String? value) {
    final jsonMap = toJson();
    if (value == null) {
      return false;
    }

    final key = jsonMap.entries
        .firstWhere(
          (entry) => entry.value == value,
          orElse: () => const MapEntry('', null),
        )
        .key;
    if (key.isEmpty) return false;
    if (currentTime == null || currentTime!.isEmpty) return false;
    return key.trim().endsWith(currentTime!.trim());
  }

  static String getJsonKeyName(String dartPropertyName) {
    const emptyModel = CurrentAttendanceModel();
    final keys = emptyModel.toJson().keys;

    final formatted = dartPropertyName
        .replaceAllMapped(
          RegExp(r'([a-z0-9])([A-Z])'),
          (m) => '${m[1]}_${m[2]}',
        )
        .toLowerCase();

    final match = keys.firstWhere(
      (key) => key.toLowerCase() == formatted,
      orElse: () => keys.firstWhere(
        (key) => key.toLowerCase().contains(formatted),
        orElse: () => dartPropertyName,
      ),
    );

    return match;
  }
}
