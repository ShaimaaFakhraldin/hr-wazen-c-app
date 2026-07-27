import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/domain/use_cases/owner_company_use_case.dart';
import 'package:hr_wazen/features/owner/companies/domain/use_cases/switch_company_use_case.dart';
import 'package:hr_wazen/features/owner/companies/presentation/cubit/owner_company_state.dart';
import 'package:injectable/injectable.dart';


@injectable
class OwnerCompanyCubit extends Cubit<OwnerCompanyState> {
  OwnerCompanyCubit(
    this._getOwnerCompanyUseCase,
    this._switchCompanyUseCase,
    this._localStorage,
  ) : super(const OwnerCompanyState.initial());

  final GetOwnerCompanyUseCase _getOwnerCompanyUseCase;
  final SwitchCompanyUseCase _switchCompanyUseCase;
  final LocalStorage _localStorage;
  OwnerCompanyModel? companies;

  /// The id of the company the logged-in user is currently scoped to.
  int? currentCompanyId;

  Future<void> getOwnerCompaniesData(bool isLoading) async {
    if (isLoading) emit(const OwnerCompanyState.loading(true));

    await _loadCurrentCompanyId();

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

  Future<void> _loadCurrentCompanyId() async {
    final raw = await _localStorage.get(StorageKeys.currentUser);
    if (raw == null || raw.isEmpty) return;
    try {
      final user = UserModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      currentCompanyId = user.companyId;
    } catch (_) {
      // Ignore malformed/legacy stored user data.
    }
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


  Future<void> switchCompanyId(
    int companyId,
    bool isLoading, {
    int? displayCompanyId,
    String? companyNameAr,
    String? companyNameEn,
  }) async {
    if (isLoading) emit(const OwnerCompanyState.switchLoading());

    final response = await _switchCompanyUseCase.execute(companyId);
    await response.fold(
          (failure) async => emit(OwnerCompanyState.error(failure.message!)),
          (success) async {
        final newCurrentCompanyId = displayCompanyId ?? companyId;
        currentCompanyId = newCurrentCompanyId;
        await _persistCurrentCompanyId(
          newCurrentCompanyId,
          companyNameAr: companyNameAr,
          companyNameEn: companyNameEn,
        );
        emit(OwnerCompanyState.success(success.message!
        ));
      },
    );
  }

  Future<void> _persistCurrentCompanyId(
    int companyId, {
    String? companyNameAr,
    String? companyNameEn,
  }) async {
    final raw = await _localStorage.get(StorageKeys.currentUser);
    if (raw == null || raw.isEmpty) return;
    try {
      final user = UserModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      await _localStorage.save(
        StorageKeys.currentUser,
        jsonEncode(
          user
              .copyWith(
                companyId: companyId,
                companyNameAr: companyNameAr ?? user.companyNameAr,
                companyNameEn: companyNameEn ?? user.companyNameEn,
              )
              .toJson(),
        ),
      );
    } catch (_) {
      // Ignore malformed/legacy stored user data.
    }
  }
}
