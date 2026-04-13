
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';

part 'employee_state.freezed.dart';
@freezed
sealed class EmployeeState with _$EmployeeState {
  const factory EmployeeState({
    @Default(false) bool isLoadingRate,
    @Default(false) bool isLoadingEmployees,
    AttendenceRateModelData? rateData,
    EmployeeInfoModelData? employeeInfoData,
    @Default([]) List<OwnerEmployeesEntityDataEmployees> employees,
    @Default([]) List<OwnerEmployeesEntityDataEmployees> searchEmployees,
    String? error,
  }) = _EmployeeState;
  // const factory EmployeeState.initial() = _Initial;
  // const factory EmployeeState.loading() = _Loading;
  // const factory EmployeeState.loadingEmp() = _LoadingEmp;
  // const factory EmployeeState.error(String? error) = _Error;
  // const factory EmployeeState.loadAttendenceRateData(AttendenceRateModelData? attendenceRate) = _LoadAttendenceRateData;
  // const factory EmployeeState.loadOwnerEmployees(List<OwnerEmployeesEntityDataEmployees> ownerEmployes) = _LoadOwnerEmployees;
}
