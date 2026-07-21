import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/enum/enum_reports_screens.dart';

part 'saved_report_filter_model.freezed.dart';
part 'saved_report_filter_model.g.dart';

@freezed
abstract class SavedReportFilterModel with _$SavedReportFilterModel {
  const factory SavedReportFilterModel({
    required String id,
    required EnumReportsScreens reportType,
    required String fromDate,
    required String toDate,
  }) = _SavedReportFilterModel;

  factory SavedReportFilterModel.fromJson(Map<String, dynamic> json) =>
      _$SavedReportFilterModelFromJson(json);
}
