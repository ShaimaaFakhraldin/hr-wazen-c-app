import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_response.freezed.dart';

part 'request_response.g.dart';

@freezed
abstract class RequestResponse with _$RequestResponse {
  const factory RequestResponse({int? status, String? message}) =
  _RequestResponse;

  factory RequestResponse.fromJson(Map<String, dynamic> json) =>
      _$RequestResponseFromJson(json);
}
