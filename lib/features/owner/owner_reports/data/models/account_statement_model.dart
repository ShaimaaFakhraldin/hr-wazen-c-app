import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_statement_model.freezed.dart';

part 'account_statement_model.g.dart';

@freezed
abstract class AccountStatementModel with _$AccountStatementModel {
  const factory AccountStatementModel({
    @JsonKey(name: 'accountName') @Default('') String accountName,
    @JsonKey(name: 'accountNo') @Default(0) int accountNo,
    @JsonKey(name: 'description') @Default('') String description,
    @JsonKey(name: 'debit') @Default(0) int debit,
    @JsonKey(name: 'credit') @Default(0) int credit,
    @JsonKey(name: 'balance') @Default(0) int balance,
    @JsonKey(name: 'entryType')  dynamic entryType,
    @JsonKey(name: 'entryNo') dynamic entryNo,
  }) = _AccountStatementModel;

  factory AccountStatementModel.fromJson(Map<String, Object?> json) =>
      _$AccountStatementModelFromJson(json);
}
