import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

part 'filter_account_balance_model.freezed.dart';

part 'filter_account_balance_model.g.dart';

@freezed
abstract class FilterAccountBalanceModel with _$FilterAccountBalanceModel {
  const factory FilterAccountBalanceModel({
    @JsonKey(name: 'accounts') @Default([]) List<AccountsModel> accounts,
    @JsonKey(name: 'accountTypes') @Default([]) List<AccountTypes> accountTypes,
    @Default([]) List<FilterAccountBalanceLevelsModel> levels,
    @JsonKey(name: 'branches') @Default([]) List<BranchesModel> branches,
    @JsonKey(name: 'fromAccount') @Default(0) int fromAccount,
    @JsonKey(name: 'toAccount') @Default(0) int toAccount,
    @Default([])
    List<FilterAccountBalanceAccNatureOptionsModel?> accNatureOptions,
  }) = _FilterAccountBalanceModel;

  factory FilterAccountBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$FilterAccountBalanceModelFromJson(json);
}

@freezed
abstract class AccountTypes with _$AccountTypes {
  const factory AccountTypes({
    @JsonKey(name: 'type') @Default(0) int type,
    @JsonKey(name: 'name') @Default('') String name,
  }) = _AccountTypes;

  factory AccountTypes.fromJson(Map<String, Object?> json) =>
      _$AccountTypesFromJson(json);
}

@freezed
abstract class FilterAccountBalanceLevelsModel with _$FilterAccountBalanceLevelsModel {
  const factory FilterAccountBalanceLevelsModel({
    int? value,
    int? label,
  }) = _FilterAccountBalanceLevelsModel;

  factory FilterAccountBalanceLevelsModel.fromJson(Map<String, dynamic> json) =>
      _$FilterAccountBalanceLevelsModelFromJson(json);
}

@freezed
abstract class FilterAccountBalanceAccNatureOptionsModel
    with _$FilterAccountBalanceAccNatureOptionsModel {
  const factory FilterAccountBalanceAccNatureOptionsModel({
    int? value,
    String? label,
  }) = _FilterAccountBalanceAccNatureOptionsModel;

  factory FilterAccountBalanceAccNatureOptionsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$FilterAccountBalanceAccNatureOptionsModelFromJson(json);
}
