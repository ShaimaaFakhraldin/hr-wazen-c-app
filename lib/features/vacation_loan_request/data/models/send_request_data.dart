import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_request_data.freezed.dart';
part 'send_request_data.g.dart';

@freezed
abstract class SendRequestData with _$SendRequestData {
  const factory SendRequestData({
    @JsonKey(name: 'request_type') int? requestType,
    @JsonKey(name: 'sub_request_type') dynamic subRequestType,
    @JsonKey(name: 'date_from') String? dateFrom,
    @JsonKey(name: 'date_to') String? dateTo,
    @JsonKey(name: 'date') String? date,
    @JsonKey(name: 'time') String? time,
    @JsonKey(name: 'longitude') String? longitude,
    @JsonKey(name: 'latitude') String? latitude,
    @JsonKey(name: 'amount') String? amount,
    @JsonKey(name: 'description') String? note,
  }) = _SendRequestData;

  factory SendRequestData.fromJson(Map<String, dynamic> json) =>
      _$SendRequestDataFromJson(json);
}
