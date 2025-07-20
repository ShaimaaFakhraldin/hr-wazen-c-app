import 'package:freezed_annotation/freezed_annotation.dart';
part 'attendence_report_details_state.freezed.dart';

@freezed
class AttendenceReportDetailsState with _$AttendenceReportDetailsState {
  const factory AttendenceReportDetailsState.initial() = _Initial;
  const factory AttendenceReportDetailsState.onDateSelected(DateTime date) =
      _OnDateSelected;
  const factory AttendenceReportDetailsState.loading() = _Loading;
}
