import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_password_request.freezed.dart';

part 'check_password_request.g.dart';

@freezed
abstract class CheckPasswordRequest with _$CheckPasswordRequest {
  const factory CheckPasswordRequest({
    String? password,
  }) = _CheckPasswordRequest;

  factory CheckPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckPasswordRequestFromJson(json);
}
