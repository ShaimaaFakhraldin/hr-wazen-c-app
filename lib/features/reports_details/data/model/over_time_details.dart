import 'dart:ui';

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
  static List<Color> getStatusColorList(List<OverTimeDetailsData> permissionModel) {
    var colors = <Color>[];

    if (permissionModel.isNotEmpty) {
      colors = const [
        Color(0xFFE65100),
        Color(0xFF3D54AD),
        Color(0xFF1B5E20),
        Color(0xFFB71C1C),
        Color(0xFFCCCCCC),
      ];
    } else {
      colors = const [
        Color(0xFFE65100),
        Color(0xFF3D54AD),
        Color(0xFF1B5E20),
        Color(0xFFB71C1C),
        Color(0xFFCCCCCC),
      ];
    }
    return colors;
  }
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
