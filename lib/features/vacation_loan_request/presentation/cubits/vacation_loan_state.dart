part of 'vacation_loan_cubit.dart';

@freezed
sealed class VacationLoanState with _$VacationLoanState {
  const factory VacationLoanState.initial() = _Initial;

  const factory VacationLoanState.loading() = _Loading;

  const factory VacationLoanState.setPostRequest(
      RequestResponse requestResponse) = _SetPostRequest;

  const factory VacationLoanState.attendanceVacationLoading() = _AttendanceVacationLoading;

  const factory VacationLoanState.getAttendanceVacationData(
      VacationAndAttendanceModel vacationAttendanceModel) = _GetAttendanceVacationData;

  const factory VacationLoanState.errorResponse(
      String message) = _ErrorResponse;
}
