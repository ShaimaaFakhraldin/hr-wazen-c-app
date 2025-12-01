import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_account_statement_model.freezed.dart';

part 'request_account_statement_model.g.dart';

@freezed
abstract class RequestAccountStatementModel
    with _$RequestAccountStatementModel {
  const factory RequestAccountStatementModel({
    @JsonKey(name: 'page') @Default(0) int page,
    @JsonKey(name: 'per_page') @Default(0) int perPage,
    @JsonKey(name: 'accountNo') @Default(0) int accountNo,
    @JsonKey(name: 'fromDate') @Default('') String fromDate,
    @JsonKey(name: 'toDate') @Default('') String toDate,
    @JsonKey(name: 'branchNos') @Default([]) List<dynamic> branchNos,
    @JsonKey(name: 'analyticNos') @Default([]) List<dynamic> analyticNos,
    @JsonKey(name: 'costCenterNo') dynamic costCenterNo,
    @JsonKey(name: 'hideBeginningBalance')
    @Default(false)
    bool hideBeginningBalance,
  }) = _RequestAccountStatementModel;

  factory RequestAccountStatementModel.fromJson(Map<String, Object?> json) =>
      _$RequestAccountStatementModelFromJson(json);
}
