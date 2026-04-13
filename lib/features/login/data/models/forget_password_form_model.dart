import 'package:freezed_annotation/freezed_annotation.dart';

part 'forget_password_form_model.freezed.dart';
part 'forget_password_form_model.g.dart';

@freezed
abstract class ForgetPasswordFormModel with _$ForgetPasswordFormModel {
  const factory ForgetPasswordFormModel({
    String? email,
    String? deviceIp,
    String? lang,
  }) = _ForgetPasswordFormModel;

  factory ForgetPasswordFormModel.fromJson(Map<String, dynamic> json) =>
      _$ForgetPasswordFormModelFromJson(json);
}
