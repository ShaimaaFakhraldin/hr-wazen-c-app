import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
part 'permission_report_details_state.freezed.dart';

@freezed
sealed class PermissionReportDetailsState with _$PermissionReportDetailsState {
  const factory PermissionReportDetailsState.initial() = _Initial;
  const factory PermissionReportDetailsState.onDateSelected(DateTime date) =
      _OnDateSelected;
  const factory PermissionReportDetailsState.loading() = _Loading;
  const factory PermissionReportDetailsState.onDateSelectedChange(
    DateTime date,
  ) = _OnDateSelectedChange;

  const factory PermissionReportDetailsState.emptyList() = _EmptyList;
  const factory PermissionReportDetailsState.loadReportDetailsList(
      List<PermissionDetailsData> permissionDetails,
      DateTime selectedDate,
  ) = _LoadReportDetailsList;
  const factory PermissionReportDetailsState.error(String? message) = _Error;
}
