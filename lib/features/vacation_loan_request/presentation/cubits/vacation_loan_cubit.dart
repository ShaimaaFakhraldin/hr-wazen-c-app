import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/vacation_loan_request/domain/use_cases/attendance_vacation_use_case.dart';
import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';
import 'package:injectable/injectable.dart';

part 'vacation_loan_state.dart';
part 'vacation_loan_cubit.freezed.dart';

@injectable
class VacationLoanCubit extends Cubit<VacationLoanState> {
  VacationLoanCubit(this.setPostRequestUseCase,this.getAttendanceVacationUseCase) : super(const VacationLoanState.initial());

  final SetPostRequestUseCase setPostRequestUseCase;
  final GetAttendanceVacationUseCase getAttendanceVacationUseCase;


  sendPostRequestsData(SendRequestData sendRequestData)
  async {
    emit(const VacationLoanState.loading());
    try {
      final response = await setPostRequestUseCase.execute(
          sendRequestData: sendRequestData);
      response.fold(
            (failure) {
          emit(VacationLoanState.errorResponse(
            failure.message ?? 'Unexpected error',
          ));
        },
            (RequestResponse requestResponse) {
          emit(VacationLoanState.setPostRequest(requestResponse));

        },
      );
    } catch (e) {
      emit(VacationLoanState.errorResponse(
        e.toString(),
      ));
    }
  }

  getAttendancevacationData()
  async {
    emit(const VacationLoanState.attendanceVacationLoading());
    try {
      final response = await getAttendanceVacationUseCase.execute();
      response.fold(
            (failure) {
          emit(VacationLoanState.errorResponse(
            failure.message ?? 'Unexpected error',
          ));
        },
            (VacationAndAttendanceModel vacationAttendanceModel) {
          emit(VacationLoanState.getAttendanceVacationData(vacationAttendanceModel));
        },
      );
    } catch (e) {
      emit(VacationLoanState.errorResponse(
        e.toString(),
      ));
    }
  }

}
