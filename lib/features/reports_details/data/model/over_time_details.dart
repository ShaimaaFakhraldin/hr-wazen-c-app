import 'package:freezed_annotation/freezed_annotation.dart';

part 'over_time_details.freezed.dart';

part 'over_time_details.g.dart';

@freezed
class OverTimeDetails with _$OverTimeDetails {
  const factory OverTimeDetails({
    int? status,
    @Default([])  List<OverTimeDetailsData> data,
  }) = _OverTimeDetails;

  factory OverTimeDetails.fromJson(Map<String, dynamic> json) =>
      _$OverTimeDetailsFromJson(json);
}

@freezed
class OverTimeDetailsData with _$OverTimeDetailsData {
  const factory OverTimeDetailsData({
    @Default([])   List<OverTimeDetailsDataOvertimes> overtimes,
    String? date,
    @JsonKey(name: 'year_month') String? yearMonth,
  }) = _OverTimeDetailsData;

  factory OverTimeDetailsData.fromJson(Map<String, dynamic> json) =>
      _$OverTimeDetailsDataFromJson(json);
}

@freezed
class OverTimeDetailsDataOvertimes with _$OverTimeDetailsDataOvertimes {
  const factory OverTimeDetailsDataOvertimes({
    String? start,
    String? end,
  }) = _OverTimeDetailsDataOvertimes;

  factory OverTimeDetailsDataOvertimes.fromJson(Map<String, dynamic> json) =>
      _$OverTimeDetailsDataOvertimesFromJson(json);
}
