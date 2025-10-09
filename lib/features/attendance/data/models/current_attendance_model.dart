import 'package:freezed_annotation/freezed_annotation.dart';

part 'current_attendance_model.freezed.dart';

part 'current_attendance_model.g.dart';

@freezed
class CurrentAttendanceModel with _$CurrentAttendanceModel {
  const factory CurrentAttendanceModel({
    String? date,
    @JsonKey(name: 'shift_no') int? shiftNo,
    @JsonKey(name: 'allow_breaks') int? allowBreaks,
    @JsonKey(name: 'allow_fingerprint_verification')
    int? allowFingerprintVerification,
    @JsonKey(name: 'time_A') String? timeA,
    @JsonKey(name: 'breaks_first_period') List<dynamic>? breaksFirstPeriod,
    @JsonKey(name: 'time_B') String? timeB,
    @JsonKey(name: 'time_C') String? timeC,
    @JsonKey(name: 'breaks_second_period') List<dynamic>? breaksSecondPeriod,
    @JsonKey(name: 'time_D') String? timeD,
  }) = _CurrentAttendanceModel;

  factory CurrentAttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$CurrentAttendanceModelFromJson(json);
}
