import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/account_balance_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/account_statement_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/sales_model.dart';

part 'reports_first_record_model.freezed.dart';

part 'reports_first_record_model.g.dart';

@freezed
abstract class ReportsFirstRecordModel with _$ReportsFirstRecordModel {
  const factory ReportsFirstRecordModel({
    String? status,
    String? message,
    ReportsFirstRecordModelData? data,
  }) = _ReportsFirstRecordModel;

  factory ReportsFirstRecordModel.fromJson(Map<String, dynamic> json) =>
      _$ReportsFirstRecordModelFromJson(json);
}

@freezed
abstract class ReportsFirstRecordModelData with _$ReportsFirstRecordModelData {
  const factory ReportsFirstRecordModelData({
    SalesModel? firstSale,
    AccountStatementModel? firstAccountStatement,
    AccountBalanceModel? firstAccountBalance,
  }) = _ReportsFirstRecordModelData;

  factory ReportsFirstRecordModelData.fromJson(Map<String, dynamic> json) =>
      _$ReportsFirstRecordModelDataFromJson(json);
}

@freezed
abstract class ReportsFirstRecordModelDataFirstSale
    with _$ReportsFirstRecordModelDataFirstSale {
  const factory ReportsFirstRecordModelDataFirstSale({
    @JsonKey(name: 'Doc_No') int? DocNo,
    @JsonKey(name: 'Doc_Dt') String? DocDt,
    String? paymentMethod,
    String? customerName,
    dynamic salesmanName,
    String? totalSales,
    String? totalDiscount,
    String? tax,
    String? net,
  }) = _ReportsFirstRecordModelDataFirstSale;

  factory ReportsFirstRecordModelDataFirstSale.fromJson(
    Map<String, dynamic> json,
  ) => _$ReportsFirstRecordModelDataFirstSaleFromJson(json);
}

@freezed
abstract class ReportsFirstRecordModelDataFirstAccountStatement
    with _$ReportsFirstRecordModelDataFirstAccountStatement {
  const factory ReportsFirstRecordModelDataFirstAccountStatement({
    String? accountName,
    int? accountNo,
    String? entryType,
    int? entryNo,
    String? description,
    String? date,
    String? debit,
    String? credit,
  }) = _ReportsFirstRecordModelDataFirstAccountStatement;

  factory ReportsFirstRecordModelDataFirstAccountStatement.fromJson(
    Map<String, dynamic> json,
  ) => _$ReportsFirstRecordModelDataFirstAccountStatementFromJson(json);
}

@freezed
abstract class ReportsFirstRecordModelDataFirstAccountBalance
    with _$ReportsFirstRecordModelDataFirstAccountBalance {
  const factory ReportsFirstRecordModelDataFirstAccountBalance({
    String? accountName,
    int? accountNo,
    @JsonKey(name: 'debit_total') int? debitTotal,
    @JsonKey(name: 'credit_total') int? creditTotal,
    @JsonKey(name: 'debit_beginning') double? debitBeginning,
    @JsonKey(name: 'credit_beginning') int? creditBeginning,
    @JsonKey(name: 'debit_ending') double? debitEnding,
    @JsonKey(name: 'credit_ending') int? creditEnding,
  }) = _ReportsFirstRecordModelDataFirstAccountBalance;

  factory ReportsFirstRecordModelDataFirstAccountBalance.fromJson(
    Map<String, dynamic> json,
  ) => _$ReportsFirstRecordModelDataFirstAccountBalanceFromJson(json);
}
