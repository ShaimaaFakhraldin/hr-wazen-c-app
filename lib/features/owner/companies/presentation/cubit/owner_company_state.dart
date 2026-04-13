import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';

part 'owner_company_state.freezed.dart';


@freezed
sealed class OwnerCompanyState with _$OwnerCompanyState {
  const factory OwnerCompanyState.initial() = _Initial;
  const factory OwnerCompanyState.loading(bool isLoading) = _Loading;
  // Add searchList here to carry the filtered results
  const factory OwnerCompanyState.loadOwnerCompanies({
    required OwnerCompanyModel ownerCompany,
    @Default([]) List<OwnerCompanyModelDataCompanies> searchList,
  }) = _LoadOwnerCompanies;
  const factory OwnerCompanyState.error(String message) = _Error;
  const factory OwnerCompanyState.switchLoading() = _SwitchLoading;
  const factory OwnerCompanyState.success(String message) = _Success;

}