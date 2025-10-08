import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';

part 'attendence_state.freezed.dart';

@freezed
class AttendanceState with _$AttendanceState {
  const factory AttendanceState.initial() = _Initial;

  const factory AttendanceState.loading() = _Loading;

  const factory AttendanceState.loadingBiometric() = _LoadingBiometric;

  const factory AttendanceState.loadingBreak() = _LoadingBreak;

  const factory AttendanceState.loadingAttendence() = _LoadingAttendence;

  const factory AttendanceState.setAttendence(
    SetAttendenceForm setAttendenceForm,
  ) = _SetAttendence;

  const factory AttendanceState.successAttendence(
    GetCurrentAttendenceModelData? data,
  ) = _SuccessAttendence;

  const factory AttendanceState.breaksLoaded({
    required GetCurrentAttendenceModelData? breaksFirstPeriod,
  }) = _BreaksLoaded;

  const factory AttendanceState.error(AppExceptions error) = _Error;

  const factory AttendanceState.successPosition({required LatLng position}) =
      _SuccessPosstion;

  const factory AttendanceState.success(
    String m,
  ) = _Sucess;

  const factory AttendanceState.attendSummaryLoading() = _AttendSummaryLoading;

  const factory AttendanceState.loadUserModel(UserModel model) = _LoadUserModel;

  const factory AttendanceState.attendSummaryLoaded(
    AttendanceSummaryModel model,
  ) = _AttendSummaryLoaded;

  const factory AttendanceState.attendSummaryError(
    AppExceptions error,
    AttendanceSummaryModel model,
  ) = _AttendSummaryError;
}
