import 'package:freezed_annotation/freezed_annotation.dart';

part 'accounts_model.freezed.dart';

part 'accounts_model.g.dart';

@freezed
abstract class AccountsModel with _$AccountsModel {
  const factory AccountsModel({
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'account_no') @Default(0) int accountNo,
  }) = _AccountsModel;

  factory AccountsModel.fromJson(Map<String, Object?> json) =>
      _$AccountsModelFromJson(json);
}
