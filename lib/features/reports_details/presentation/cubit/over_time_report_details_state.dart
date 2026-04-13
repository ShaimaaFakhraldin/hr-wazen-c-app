import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';

part 'over_time_report_details_state.freezed.dart';

@freezed
sealed class OverTimeReportDetailsState with _$OverTimeReportDetailsState {
  const factory OverTimeReportDetailsState.initial() = _Initial;
  const factory OverTimeReportDetailsState.onDateSelected(DateTime date) =
  _OnDateSelected;
  const factory OverTimeReportDetailsState.loading() = _Loading;
  const factory OverTimeReportDetailsState.onDateSelectedChange(
      DateTime date,
      ) = _OnDateSelectedChange;

  const factory OverTimeReportDetailsState.emptyList() = _EmptyList;
  const factory OverTimeReportDetailsState.loadReportDetailsList(
      OverTimeDetailsData holidayDetails,
      DateTime selectedDate,
      ) = _LoadReportDetailsList;
  const factory OverTimeReportDetailsState.error(String? message) = _Error;
}
