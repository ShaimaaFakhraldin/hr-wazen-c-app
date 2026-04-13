import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'request_account_statement_model.freezed.dart';

part 'request_account_statement_model.g.dart';

String _formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

@freezed
abstract class RequestAccountStatementModel with _$RequestAccountStatementModel {
  const factory RequestAccountStatementModel({
    @JsonKey(name: 'page') @Default(1) int page,
    @JsonKey(name: 'per_page') @Default(15) int perPage,
    @JsonKey(name: 'accountNo') @Default(0) int accountNo,
    required String fromDate,
    required String toDate,
    @JsonKey(name: 'branchNos') @Default([]) List<int?> branchNos,
    @JsonKey(name: 'analyticNos') @Default([]) List<int?> analyticNos,
    @JsonKey(name: 'costCenterNo') int? costCenterNo,
    @JsonKey(name: 'hideBeginningBalance')
    @Default(false)
    bool hideBeginningBalance,
  }) = _RequestAccountStatementModel;

  factory RequestAccountStatementModel.fromJson(Map<String, Object?> json) =>
      _$RequestAccountStatementModelFromJson(json);

  /// Factory for default values
  factory RequestAccountStatementModel.createDefault({
    int page = 1,
    int perPage = 15,
    int accountNo = 0,
    String? fromDate,
    String? toDate,
    List<int?>? branchNos,
    List<int?>? analyticNos,
    int? costCenterNo,
    bool hideBeginningBalance = false,
  }) {
    final now = DateTime.now();
    return RequestAccountStatementModel(
      page: page,
      perPage: perPage,
      accountNo: accountNo,
      fromDate: fromDate ?? _formatDate(now.subtract(const Duration(days: 60))),
      toDate: toDate ?? _formatDate(now),
      branchNos: branchNos ?? [],
      analyticNos: analyticNos ?? [],
      costCenterNo: costCenterNo,
      hideBeginningBalance: hideBeginningBalance,
    );
  }
}
