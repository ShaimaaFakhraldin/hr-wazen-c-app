// import 'package:bloc/bloc.dart';
// import 'package:hr_wazen/features/owner/employees/doamin/use_cases/get_employee_attendence_rate_use_case.dart';
// import 'package:hr_wazen/features/owner/employees/doamin/use_cases/get_owner_employees_use_case.dart';
// import 'package:hr_wazen/features/owner/employees/employees.dart';
// import 'package:injectable/injectable.dart';
// import 'package:freezed_annotation/freezed_annotation.dart';
//
// // @injectable
// // class EmployeeCubit extends Cubit<EmployeeState> {
// //   EmployeeCubit(this.getEmployeeAttendenceRateUseCase, this.getOwnerEmployeesUseCase)
// //       : super(const EmployeeState());
// //
// //   final GetEmployeeAttendenceRateUseCase getEmployeeAttendenceRateUseCase;
// //   final GetOwnerEmployeesUseCase getOwnerEmployeesUseCase;
// //
// //   Future<void> getEmployeeAttendenceRate(String dateType) async {
// //     emit(state.copyWith(isLoadingRate: true));
// //
// //     final response = await getEmployeeAttendenceRateUseCase.execute(dateType);
// //
// //     response.fold(
// //           (failure) => emit(state.copyWith(
// //         isLoadingRate: false,
// //         error: failure.message,
// //       )),
// //           (success) => emit(state.copyWith(
// //         isLoadingRate: false,
// //         rateData: success.data,
// //       )),
// //     );
// //   }
// //
// //   Future<void> getEmployees() async {
// //     emit(state.copyWith(isLoadingEmployees: true));
// //
// //     final response = await getOwnerEmployeesUseCase.execute();
// //
// //     response.fold(
// //           (failure) => emit(state.copyWith(
// //         isLoadingEmployees: false,
// //         error: failure.message,
// //       )),
// //           (success) => emit(state.copyWith(
// //         isLoadingEmployees: false,
// //         employees: success.data!.employees,
// //       )),
// //     );
// //   }
// // }
//
// @injectable
// class EmployeeCubit extends Cubit<EmployeeState> {
//   EmployeeCubit(this.getEmployeeAttendenceRateUseCase, this.getOwnerEmployeesUseCase)
//       : super(const EmployeeState());
//
//   final GetEmployeeAttendenceRateUseCase getEmployeeAttendenceRateUseCase;
//   final GetOwnerEmployeesUseCase getOwnerEmployeesUseCase;
//
//   Future<void> getEmployeeAttendenceRate(String dateType) async {
//     emit(state.copyWith(isLoadingRate: true));
//
//     final response = await getEmployeeAttendenceRateUseCase.execute(dateType);
//
//     response.fold(
//           (failure) => emit(state.copyWith(
//         isLoadingRate: false,
//         error: failure.message,
//       )),
//           (success) => emit(state.copyWith(
//         isLoadingRate: false,
//         rateData: success.data,
//       )),
//     );
//   }
//
//   Future<void> getEmployees() async {
//     emit(state.copyWith(isLoadingEmployees: true));
//
//     final response = await getOwnerEmployeesUseCase.execute();
//
//     response.fold(
//           (failure) => emit(state.copyWith(
//         isLoadingEmployees: false,
//         error: failure.message,
//       )),
//           (success) => emit(state.copyWith(
//         isLoadingEmployees: false,
//         employees: success.data!.employees,
//       )),
//     );
//   }
// }
import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/employees/doamin/use_cases/get_employee_attendence_rate_use_case.dart';
import 'package:hr_wazen/features/owner/employees/doamin/use_cases/get_owner_employees_use_case.dart';
import 'package:hr_wazen/features/owner/employees/presentation/cubits/employee_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class EmployeeCubit extends Cubit<EmployeeState> {
  EmployeeCubit(this.getEmployeeAttendenceRateUseCase, this.getOwnerEmployeesUseCase)
      : super(const EmployeeState());

  final GetEmployeeAttendenceRateUseCase getEmployeeAttendenceRateUseCase;
  final GetOwnerEmployeesUseCase getOwnerEmployeesUseCase;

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
            (failure) => emit(state.copyWith(isLoadingEmployees: false, error: failure.message)),
            (success) => emit(state.copyWith(isLoadingEmployees: false, employees: success.data?.employees ?? [])),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingEmployees: false, error: e.toString()));
    }
  }
}
