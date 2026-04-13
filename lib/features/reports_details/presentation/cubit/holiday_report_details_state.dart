
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';

part 'holiday_report_details_state.freezed.dart';

@freezed
sealed class HolidayReportDetailsState with _$HolidayReportDetailsState {
  const factory HolidayReportDetailsState.initial() = _Initial;
  const factory HolidayReportDetailsState.onDateSelected(DateTime date) =
  _OnDateSelected;
  const factory HolidayReportDetailsState.loading() = _Loading;
  const factory HolidayReportDetailsState.onDateSelectedChange(
      DateTime date,
      ) = _OnDateSelectedChange;

  const factory HolidayReportDetailsState.emptyList() = _EmptyList;
  const factory HolidayReportDetailsState.loadReportDetailsList(
      List<HolidayDetailsData> holidayDetails,
      DateTime selectedDate,
      ) = _LoadReportDetailsList;
  const factory HolidayReportDetailsState.error(String? message) = _Error;
}
