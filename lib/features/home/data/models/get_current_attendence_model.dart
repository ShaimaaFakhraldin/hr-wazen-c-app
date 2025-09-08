import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_current_attendence_model.freezed.dart';

part 'get_current_attendence_model.g.dart';

@freezed
class GetCurrentAttendenceModel with _$GetCurrentAttendenceModel {
  const factory GetCurrentAttendenceModel({
    int? status,
    GetCurrentAttendenceModelData? data,
  }) = _GetCurrentAttendenceModel;

  factory GetCurrentAttendenceModel.fromJson(Map<String, dynamic> json) =>
      _$GetCurrentAttendenceModelFromJson(json);
}

@freezed
class GetCurrentAttendenceModelData with _$GetCurrentAttendenceModelData {
  const factory GetCurrentAttendenceModelData({
    String? date,
    @JsonKey(name: 'time_A') String? timeA,
    @JsonKey(name: 'breaks_first_period') List<BreakPeriod>? breaksFirstPeriod,
    @JsonKey(name: 'time_B') String? timeB,
    @JsonKey(name: 'time_C') String? timeC,
    @JsonKey(name: 'breaks_second_period') List<BreakPeriod>? breaksSecondPeriod,
    @JsonKey(name: 'time_D') String? timeD,
  }) = _GetCurrentAttendenceModelData;

  factory GetCurrentAttendenceModelData.fromJson(Map<String, dynamic> json) =>
      _$GetCurrentAttendenceModelDataFromJson(json);
}
@freezed
class BreakPeriod with _$BreakPeriod {
  const factory BreakPeriod({
    String? start,
    String? end,
  }) = _BreakPeriod;

  factory BreakPeriod.fromJson(Map<String, dynamic> json) =>
      _$BreakPeriodFromJson(json);
}