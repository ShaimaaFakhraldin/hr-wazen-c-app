import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_password_form.freezed.dart';

part 'change_password_form.g.dart';

@freezed
abstract class ChangePasswordForm with _$ChangePasswordForm {
  const factory ChangePasswordForm({
    @JsonKey(name: 'current_password') String? currentPassword,
    @JsonKey(name: 'new_password') String? newPassword,
    @JsonKey(name: 'new_password_confirmation') String? newPasswordConfirmation,
  }) = _ChangePasswordForm;

  factory ChangePasswordForm.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordFormFromJson(json);
}
