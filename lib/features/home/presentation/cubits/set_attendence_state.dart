import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hr_wazen/features/home/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';

part 'set_attendence_state.freezed.dart';

@freezed
class SetAttendenceState with _$SetAttendenceState {
  const factory SetAttendenceState.initial() = _Initial;
  const factory SetAttendenceState.loading() = _Loading;
  const factory SetAttendenceState.loadingBiometric() = _LoadingBiometric;
  const factory SetAttendenceState.loadingBreak() = _LoadingBreak;
  const factory SetAttendenceState.loadingAttendence() = _LoadingAttendence;
  const factory SetAttendenceState.setAttendence(
    SetAttendenceForm setAttendenceForm,
  ) = _SetAttendence;
  const factory SetAttendenceState.successAttendence(
      GetCurrentAttendenceModelData? data,
      ) = _SuccessAttendence;

  const factory SetAttendenceState.breaksLoaded({
    required GetCurrentAttendenceModelData? breaksFirstPeriod,
  }) = _BreaksLoaded;

  const factory SetAttendenceState.error(String message) = _Error;
  const factory SetAttendenceState.successPosition({required LatLng position}) = _SuccessPosstion;
  const factory SetAttendenceState.success(String message) = _Sucess;
}
