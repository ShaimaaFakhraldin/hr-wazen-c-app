import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';
part 'attendence_report_details_state.freezed.dart';

@freezed
class AttendenceReportDetailsState with _$AttendenceReportDetailsState {
  const factory AttendenceReportDetailsState.initial() = _Initial;
  const factory AttendenceReportDetailsState.onDateSelected(DateTime date) =
      _OnDateSelected;
  const factory AttendenceReportDetailsState.loading() = _Loading;
  const factory AttendenceReportDetailsState.onDateSelectedChange(
    DateTime date,
  ) = _OnDateSelectedChange;

  const factory AttendenceReportDetailsState.emptyList() = _EmptyList;
  const factory AttendenceReportDetailsState.loadReportDetailsList(
      List<PermissionDetailsData> permissionDetails,
      DateTime selectedDate,
  ) = _LoadReportDetailsList;
  const factory AttendenceReportDetailsState.error(String? message) = _Error;
}
