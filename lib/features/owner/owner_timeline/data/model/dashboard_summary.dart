import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_summary.freezed.dart';
part 'dashboard_summary.g.dart';

@freezed
abstract class DashboardSummary with _$DashboardSummary {

  const factory DashboardSummary({String? status, String? message, DashboardSummaryData? data,}) = _DashboardSummary;

  factory DashboardSummary.fromJson(Map<String, dynamic> json) => _$DashboardSummaryFromJson(json);
}

@freezed
abstract class DashboardSummaryData with _$DashboardSummaryData {

  const factory DashboardSummaryData({int? employees, int? projects, int? sales,}) = _DashboardSummaryData;

  factory DashboardSummaryData.fromJson(Map<String, dynamic> json) => _$DashboardSummaryDataFromJson(json);
}
