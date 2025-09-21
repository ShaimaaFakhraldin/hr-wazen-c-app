import 'package:freezed_annotation/freezed_annotation.dart';

part 'permission_report_entity.freezed.dart';

part 'permission_report_entity.g.dart';

@freezed
class PermissionReportEntity with _$PermissionReportEntity {
  const factory PermissionReportEntity({
    int? status,
    List<PermissionReportDataEntity?>? data,
  }) = _PermissionReportEntity;

  factory PermissionReportEntity.fromJson(Map<String, dynamic> json) =>
      _$PermissionReportEntityFromJson(json);
}

@freezed
class PermissionReportDataEntity with _$PermissionReportDataEntity {
  const factory PermissionReportDataEntity({
    String? name,
    @JsonKey(name: 'year_month') String? yearMonth,
    @JsonKey(name: 'year_month_translated') String? yearMonthTranslated,
    @JsonKey(name: 'decision_count') int? decisionCount,
  }) = _PermissionReportDataEntity;

  factory PermissionReportDataEntity.fromJson(Map<String, dynamic> json) =>
      _$PermissionReportDataEntityFromJson(json);
}
