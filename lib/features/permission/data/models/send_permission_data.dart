import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_permission_data.freezed.dart';
part 'send_permission_data.g.dart';

@freezed
abstract class SendPermissionData with _$SendPermissionData {
  const factory SendPermissionData({
    @JsonKey(name: 'request_type') int? requestType,
    @JsonKey(name: 'sub_request_type') int? subRequestType,
    @JsonKey(name: 'date_from') String? dateFrom,
    @JsonKey(name: 'date_to') String? dateTo,
    @JsonKey(name: 'time_from') String? timeFrom,
    @JsonKey(name: 'time_to') String? timeTo,
    @JsonKey(name: 'description') String? note,
  }) = _SendPermissionData;

  factory SendPermissionData.fromJson(Map<String, dynamic> json) =>
      _$SendPermissionDataFromJson(json);
}
