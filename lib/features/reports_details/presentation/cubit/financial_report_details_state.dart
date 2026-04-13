

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
part  'financial_report_details_state.freezed.dart';
@freezed
sealed class FinancialReportDetailsState with _$FinancialReportDetailsState {
  const factory FinancialReportDetailsState.initial() = _Initial;
  const factory FinancialReportDetailsState.onDateSelected(DateTime date) =
  _OnDateSelected;
  const factory FinancialReportDetailsState.loading() = _Loading;
  const factory FinancialReportDetailsState.onDateSelectedChange(
      DateTime date,
      ) = _OnDateSelectedChange;

  const factory FinancialReportDetailsState.emptyList() = _EmptyList;
  const factory FinancialReportDetailsState.loadReportDetailsList(
      FinancialDetailsData holidayDetails,
      DateTime selectedDate,
      ) = _LoadReportDetailsList;
  const factory FinancialReportDetailsState.error(String? message) = _Error;
}
