import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_balance_model.freezed.dart';

part 'account_balance_model.g.dart';

@freezed
abstract class AccountBalanceModel with _$AccountBalanceModel {
  const factory AccountBalanceModel({
    @JsonKey(name: 'acc_name') @Default('') String accName,
    @JsonKey(name: 'account_no') @Default(0) int accountNo,
    @JsonKey(name: 'debit_total') dynamic  debitTotal,
    @JsonKey(name: 'credit_total') dynamic creditTotal,
    @JsonKey(name: 'debit_beginning') dynamic debitBeginning,
    @JsonKey(name: 'credit_beginning') dynamic  creditBeginning,
    @JsonKey(name: 'debit_ending') @Default(0) int debitEnding,
    @JsonKey(name: 'credit_ending') @Default(0.0) double creditEnding,
  }) = _AccountBalanceModel;

  factory AccountBalanceModel.fromJson(Map<String, Object?> json) =>
      _$AccountBalanceModelFromJson(json);
}
