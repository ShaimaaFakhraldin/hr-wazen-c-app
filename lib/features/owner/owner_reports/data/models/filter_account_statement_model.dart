import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

part 'filter_account_statement_model.freezed.dart';
part 'filter_account_statement_model.g.dart';

@freezed
abstract class FilterAccountStatementModel with _$FilterAccountStatementModel {
  const factory FilterAccountStatementModel({
    @Default([]) List<AccountsModel?>? accounts,
    @Default([]) List<BranchesModel?> branches,
    @Default([]) List<FilterAccountStatementDataCostCentersModel?> costCenters,
    @Default([]) List<
        FilterAccountStatementDataAnalyticAccountsModel?> analyticAccounts,
    @Default(false) @JsonKey(
        name: 'allow_analytic_accounts') bool allowAnalyticAccounts,
    int? fromAccount,
  }) = _FilterAccountStatementModel;

  factory FilterAccountStatementModel.fromJson(Map<String, dynamic> json) =>
      _$FilterAccountStatementModelFromJson(json);

  // ---------------------------------------------------------------------------
  // ⭐ CREATE DEFAULT (for API requests / initial state)
  // ---------------------------------------------------------------------------
  factory FilterAccountStatementModel.createDefault() {
    return const FilterAccountStatementModel(
      accounts: [],
      branches: [],
      costCenters: [],
      analyticAccounts: [],
      allowAnalyticAccounts: false,
      fromAccount: 0,
    );
  }
}

@freezed
abstract class FilterAccountStatementDataCostCentersModel
    with _$FilterAccountStatementDataCostCentersModel {
  const factory FilterAccountStatementDataCostCentersModel({
    @JsonKey(name: 'Costcntr_No') int? CostcntrNo,
    String? name,
  }) = _FilterAccountStatementDataCostCentersModel;

  factory FilterAccountStatementDataCostCentersModel.fromJson(
      Map<String, dynamic> json) =>
      _$FilterAccountStatementDataCostCentersModelFromJson(json);
}

@freezed
abstract class FilterAccountStatementDataAnalyticAccountsModel
    with _$FilterAccountStatementDataAnalyticAccountsModel {
  const factory FilterAccountStatementDataAnalyticAccountsModel({
    @JsonKey(name: 'AccAnalytic_No') String? AccAnalyticNo,
    String? name,
  }) = _FilterAccountStatementDataAnalyticAccountsModel;

  factory FilterAccountStatementDataAnalyticAccountsModel.fromJson(
      Map<String, dynamic> json) =>
      _$FilterAccountStatementDataAnalyticAccountsModelFromJson(json);
}
