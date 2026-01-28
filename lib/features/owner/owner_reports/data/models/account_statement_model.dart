import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_statement_model.freezed.dart';
part 'account_statement_model.g.dart';

@freezed
abstract class AccountStatementModel with _$AccountStatementModel {
  const factory AccountStatementModel({
    @JsonKey(name: 'accountName') @Default('') String accountName,
    @JsonKey(name: 'accountNo') @Default(0) int accountNo,
    @JsonKey(name: 'description') @Default('') String description,
    @JsonKey(name: 'debit') dynamic debit,
    @JsonKey(name: 'credit') dynamic credit,
    @JsonKey(name: 'balance') @Default(0) int balance,
    @JsonKey(name: 'entryType') dynamic entryType,
    @JsonKey(name: 'entryNo') dynamic entryNo,
    @JsonKey(name: 'date') @Default('') String date,
  }) = _AccountStatementModel;

  factory AccountStatementModel.fromJson(Map<String, Object?> json) =>
      _$AccountStatementModelFromJson(json);

  /// 🔹 Mock factory (for UI / testing)
  factory AccountStatementModel.mock({
    int accountNo = -1,
  }) {
    return AccountStatementModel(
      accountName: 'Mock Account',
      accountNo: accountNo,
      description: 'Mock transaction description',
      debit: 500.0,
      credit: 0.0,
      balance: 1500,
      entryType: 'Debit',
      entryNo: 12345,
      date: '2025-01-15',
    );
  }
}
