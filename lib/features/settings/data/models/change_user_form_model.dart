import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_user_form_model.freezed.dart';
part 'change_user_form_model.g.dart';

@freezed
abstract class ChangeUserFormModel with _$ChangeUserFormModel {
  const factory ChangeUserFormModel({
    int? user_id,
    int? company_id,
    String? user_type,
  }) = _ChangeUserFormModel;

  factory ChangeUserFormModel.fromJson(Map<String, dynamic> json) =>
      _$ChangeUserFormModelFromJson(json);
}