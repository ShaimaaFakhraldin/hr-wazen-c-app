import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/domain/use_cases/owner_company_use_case.dart';
import 'package:hr_wazen/features/owner/companies/domain/use_cases/switch_company_use_case.dart';
import 'package:hr_wazen/features/owner/companies/presentation/cubit/owner_company_state.dart';
import 'package:injectable/injectable.dart';


@injectable
class OwnerCompanyCubit extends Cubit<OwnerCompanyState> {
  OwnerCompanyCubit(this._getOwnerCompanyUseCase, this._switchCompanyUseCase) : super(const OwnerCompanyState.initial());

  final GetOwnerCompanyUseCase _getOwnerCompanyUseCase;
  final SwitchCompanyUseCase _switchCompanyUseCase;
  OwnerCompanyModel? companies;

  Future<void> getOwnerCompaniesData(bool isLoading) async {
    if (isLoading) emit(const OwnerCompanyState.loading(true));

    final response = await _getOwnerCompanyUseCase.execute();
    response.fold(
          (failure) => emit(OwnerCompanyState.error(failure.message!)),
          (success) {
        companies = success;
        // Initially, searchList is the full list
        emit(OwnerCompanyState.loadOwnerCompanies(
          ownerCompany: success,
          searchList: success.data?.companies ?? [],
        ));
      },
    );
  }

  void searchCompanies(String query) {
    if (companies == null) return;

    final allCompanies = companies?.data?.companies ?? [];

    if (query.isEmpty) {
      emit(OwnerCompanyState.loadOwnerCompanies(
        ownerCompany: companies!,
        searchList: allCompanies,
      ));
    } else {
      final input = query.toLowerCase();

      final filteredList = allCompanies.where((company) {
        final nameAr = company.companyNameAr?.toLowerCase() ?? '';
        final nameEn = company.companyNameEn?.toLowerCase() ?? '';
        final id = company.companyId?.toString() ?? '';

        return nameAr.contains(input) ||
            nameEn.contains(input) ||
            id.contains(input);
      }).toList();

      emit(OwnerCompanyState.loadOwnerCompanies(
        ownerCompany: companies!,
        searchList: filteredList,
      ));
    }
  }


  Future<void> switchCompanyId(int companyId,bool isLoading) async {
    if (isLoading) emit(const OwnerCompanyState.switchLoading());

    final response = await _switchCompanyUseCase.execute(companyId);
    response.fold(
          (failure) => emit(OwnerCompanyState.error(failure.message!)),
          (success) {

        emit(OwnerCompanyState.success(success.message!
        ));
      },
    );
  }
}
