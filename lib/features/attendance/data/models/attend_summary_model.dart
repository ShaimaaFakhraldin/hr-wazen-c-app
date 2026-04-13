import 'package:freezed_annotation/freezed_annotation.dart';

part 'attend_summary_model.freezed.dart';

part 'attend_summary_model.g.dart';

@freezed
abstract class AttendSummaryModel with _$AttendSummaryModel {
  const factory AttendSummaryModel({
    @JsonKey(name: 'attend_and_departure') @Default(0) int attendAndDeparture,
    @JsonKey(name: 'absence_days') @Default(0) int absenceDays,
    @JsonKey(name: 'year_month') String? yearMonth,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'year_month_translated') String? yearMonthTranslated,
    @Default(0) int days,
    @JsonKey(name: 'delay_hours') @Default(0) int delayHours,
  }) = _AttendSummaryModel;

  factory AttendSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$AttendSummaryModelFromJson(json);
}
