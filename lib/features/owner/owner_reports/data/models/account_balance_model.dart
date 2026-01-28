import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_balance_model.freezed.dart';
part 'account_balance_model.g.dart';

@freezed
abstract class AccountBalanceModel with _$AccountBalanceModel {
  const factory AccountBalanceModel({
    @JsonKey(name: 'acc_name') @Default('') String accName,
    @JsonKey(name: 'account_no') @Default(0) int accountNo,
    @JsonKey(name: 'debit_total') dynamic debitTotal,
    @JsonKey(name: 'credit_total') dynamic creditTotal,
    @JsonKey(name: 'debit_beginning') dynamic debitBeginning,
    @JsonKey(name: 'credit_beginning') dynamic creditBeginning,
    @JsonKey(name: 'debit_ending') @Default(0) int debitEnding,
    @JsonKey(name: 'credit_ending') @Default(0.0) double creditEnding,
  }) = _AccountBalanceModel;

  factory AccountBalanceModel.fromJson(Map<String, Object?> json) =>
      _$AccountBalanceModelFromJson(json);

  /// 🔹 Mock factory (for UI / testing)
  factory AccountBalanceModel.mock({
    int accountNo = -1,
  }) {
    return AccountBalanceModel(
      accName: 'Mock Account',
      accountNo: accountNo,
      debitTotal: 1200.0,
      creditTotal: 500.0,
      debitBeginning: 1000.0,
      creditBeginning: 200.0,
      debitEnding: 1500,
      creditEnding: 700.0,
    );
  }
}
