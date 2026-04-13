import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';

part 'over_time_details.freezed.dart';

part 'over_time_details.g.dart';

@freezed
abstract class OverTimeDetails with _$OverTimeDetails {
  const factory OverTimeDetails({
    int? status,
    @Default([])  List<OverTimeDetailsData> data,
  }) = _OverTimeDetails;

  factory OverTimeDetails.fromJson(Map<String, dynamic> json) =>
      _$OverTimeDetailsFromJson(json);
}

@freezed
abstract class OverTimeDetailsData with _$OverTimeDetailsData {
  const factory OverTimeDetailsData({
    @Default([]) List<OverTimeDetailsDataOvertimes> overtimes,
    String? date,
    @JsonKey(name: 'year_month') String? yearMonth,
  }) = _OverTimeDetailsData;

  factory OverTimeDetailsData.fromJson(Map<String, dynamic> json) =>
      _$OverTimeDetailsDataFromJson(json);

  static List<Map<String, dynamic>> getEventsMap(List<OverTimeDetailsData> overTime) {
    final eventsList = <Map<String, dynamic>>[];
    for (final task in overTime) {
      eventsList.add(task.toJson());
    }
    return eventsList;
  }
  static List<Color> getStatusColorList() {
    return AppColors.eventColors;
  }
}

@freezed
abstract class OverTimeDetailsDataOvertimes with _$OverTimeDetailsDataOvertimes {
  const factory OverTimeDetailsDataOvertimes({
    String? start,
    String? end,
  }) = _OverTimeDetailsDataOvertimes;

  factory OverTimeDetailsDataOvertimes.fromJson(Map<String, dynamic> json) =>
      _$OverTimeDetailsDataOvertimesFromJson(json);

}
