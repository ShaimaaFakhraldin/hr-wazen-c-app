import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_balance_model.freezed.dart';

part 'account_balance_model.g.dart';

@freezed
abstract class AccountBalanceModel with _$AccountBalanceModel {
  const factory AccountBalanceModel({
    @JsonKey(name: 'acc_name') @Default('') String accName,
    @JsonKey(name: 'account_no') @Default(0) int accountNo,
    @JsonKey(name: 'debit_total') @Default('') String debitTotal,
    @JsonKey(name: 'credit_total') @Default('') String creditTotal,
    @JsonKey(name: 'debit_beginning') @Default('') String debitBeginning,
    @JsonKey(name: 'credit_beginning') @Default('') String creditBeginning,
    @JsonKey(name: 'debit_ending') @Default(0) int debitEnding,
    @JsonKey(name: 'credit_ending') @Default(0.0) double creditEnding,
  }) = _AccountBalanceModel;

  factory AccountBalanceModel.fromJson(Map<String, Object?> json) =>
      _$AccountBalanceModelFromJson(json);
}
