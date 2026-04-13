import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
part 'attendance_report_details_state.freezed.dart';

@freezed
sealed class AttendenceReportDetailsState with _$AttendenceReportDetailsState {
  const factory AttendenceReportDetailsState.initial() = _Initial;
  const factory AttendenceReportDetailsState.onDateSelected(DateTime date) =
  _OnDateSelected;
  const factory AttendenceReportDetailsState.loading() = _Loading;
  const factory AttendenceReportDetailsState.onDateSelectedChange(
      DateTime date,
      ) = _OnDateSelectedChange;

  const factory AttendenceReportDetailsState.emptyList() = _EmptyList;
  const factory AttendenceReportDetailsState.loadReportDetailsList(
      List<AttendenceDetailsDataAttendance> permissionDetails,
      DateTime selectedDate,
      ) = _LoadReportDetailsList;
  const factory AttendenceReportDetailsState.error(String? message) = _Error;
}
