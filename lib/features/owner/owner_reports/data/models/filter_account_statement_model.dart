import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

part 'filter_account_statement_model.freezed.dart';

part 'filter_account_statement_model.g.dart';

@freezed
abstract class FilterAccountStatementModel with _$FilterAccountStatementModel {
  const factory FilterAccountStatementModel({
    @JsonKey(name: 'accounts') @Default([]) List<AccountsModel> accounts,
    @JsonKey(name: 'branches') @Default([]) List<BranchesModel> branches,
    @JsonKey(name: 'costCenters') @Default([]) List<CostCenters> costCenters,
    @JsonKey(name: 'analyticAccounts')
    @Default([])
    List<dynamic> analyticAccounts,
    @JsonKey(name: 'fromAccount') @Default(0) int fromAccount,
  }) = _FilterAccountStatementModel;

  factory FilterAccountStatementModel.fromJson(Map<String, Object?> json) =>
      _$FilterAccountStatementModelFromJson(json);
}

@freezed
abstract class CostCenters with _$CostCenters {
  const factory CostCenters({
    @JsonKey(name: 'Costcntr_No') @Default(0) int CostcntrNo,
    @JsonKey(name: 'name') @Default('') String name,
  }) = _CostCenters;

  factory CostCenters.fromJson(Map<String, Object?> json) =>
      _$CostCentersFromJson(json);
}
