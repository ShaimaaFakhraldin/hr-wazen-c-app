import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_form_entity.freezed.dart';
part 'login_form_entity.g.dart';

@freezed
class LoginFormEntity with _$LoginFormEntity {
  const factory LoginFormEntity({
    String? username,
    String? password,
    String? lang,
  }) = _LoginFormEntity;

  factory LoginFormEntity.fromJson(Map<String, dynamic> json) =>
      _$LoginFormEntityFromJson(json);
}
