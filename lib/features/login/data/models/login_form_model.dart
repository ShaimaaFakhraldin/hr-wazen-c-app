import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_form_model.freezed.dart';
part 'login_form_model.g.dart';

@freezed
abstract class LoginFormModel with _$LoginFormModel {
  const factory LoginFormModel({
    String? username,
    String? password,
    String? deviceIp,
    String? login_type,
    String? fcm_token,
  }) = _LoginFormModel;

  factory LoginFormModel.fromJson(Map<String, dynamic> json) =>
      _$LoginFormModelFromJson(json);
}
