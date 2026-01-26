
import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/doamin/use_cases/get_employee_attendence_rate_use_case.dart';
import 'package:hr_wazen/features/owner/employees/doamin/use_cases/get_employee_info_use_case.dart';
import 'package:hr_wazen/features/owner/employees/doamin/use_cases/get_owner_employees_use_case.dart';
import 'package:hr_wazen/features/owner/employees/presentation/cubits/employee_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class EmployeeCubit extends Cubit<EmployeeState> {
  EmployeeCubit(this.getEmployeeAttendenceRateUseCase, this.getOwnerEmployeesUseCase, this._getEmployeeInfoUseCase)
      : super(const EmployeeState());

  final GetEmployeeAttendenceRateUseCase getEmployeeAttendenceRateUseCase;
  final GetOwnerEmployeesUseCase getOwnerEmployeesUseCase;
  final GetEmployeeInfoUseCase _getEmployeeInfoUseCase;
  OwnerEmployeesEntityData? ownerEmployeesEntityData;
  List<OwnerEmployeesEntityDataEmployees> _allEmployees = [];
  bool hasSearched = false;


  Future<void> getEmployeeAttendenceRate(String dateType, {bool showLoader = true}) async {
    if (showLoader) emit(state.copyWith(isLoadingRate: true, error: null));
    try {
      final response = await getEmployeeAttendenceRateUseCase.execute(dateType);
      response.fold(
            (failure) => emit(state.copyWith(isLoadingRate: false, error: failure.message)),
            (success) => emit(state.copyWith(isLoadingRate: false, rateData: success.data)),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingRate: false, error: e.toString()));
    }
  }

  Future<void> getEmployees({bool showLoader = true}) async {
    if (showLoader) emit(state.copyWith(isLoadingEmployees: true, error: null));

    try {
      final response = await getOwnerEmployeesUseCase.execute();
      response.fold(
            (failure) =>
            emit(state.copyWith(isLoadingEmployees: false, error: failure.message)),
            (success) {
              print('✅ SUCCESS employees count: ${success.data?.employees?.length}');
          ownerEmployeesEntityData = success.data;
          _allEmployees = success.data?.employees ?? [];
          emit(
            state.copyWith(
              isLoadingEmployees: false,
              employees: _allEmployees,
              searchEmployees:_allEmployees
            ),
          );
        },
      );
    } catch (e) {
      emit(state.copyWith(isLoadingEmployees: false, error: e.toString()));
    }
  }

// Inside EmployeeCubit
  Future<void> getEmployeeInfo(int id, String attendence, String task, {bool showLoader = true, bool isUpdate = false}) async {
    // If it's an update from dropdown, only set the rate loading flag
    if (isUpdate) {
      emit(state.copyWith(isLoadingRate: true));
    } else if (showLoader) {
      emit(state.copyWith(isLoadingEmployees: true, error: null));
    }

    try {
      final response = await _getEmployeeInfoUseCase.execute(id, attendence, task);
      response.fold(
            (failure) => emit(state.copyWith(isLoadingEmployees: false, isLoadingRate: false, error: failure.message)),
            (success) => emit(state.copyWith(
            isLoadingEmployees: false,
            isLoadingRate: false,
            employeeInfoData: success.data
        )),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingEmployees: false, isLoadingRate: false, error: e.toString()));
    }
  }

  void searchEmployees(String query) {
    hasSearched = true;
    print('DATTTA');
    print(_allEmployees);
    final filtered = _allEmployees.where((emp) {
      final name = emp.employeeName?.toLowerCase() ?? '';
      final job = emp.job?.nameEn?.toLowerCase() ?? '';
      final jobAr = emp.job?.nameAr?.toLowerCase() ?? '';
      final id = emp.id?.toString() ?? '';
      final q = query.toLowerCase();

      return name.contains(q) || job.contains(q) || id.contains(q) ||  jobAr.contains(q);
    }).toList();
    print('filtered');
print(filtered);
    emit(state.copyWith(searchEmployees: filtered));
  }




}
