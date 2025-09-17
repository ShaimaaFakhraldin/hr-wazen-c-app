import 'package:freezed_annotation/freezed_annotation.dart';

part 'vacation_report_entity.freezed.dart';

part 'vacation_report_entity.g.dart';

@freezed
class VacationReportEntity with _$VacationReportEntity {
  const factory VacationReportEntity({
    int? status,
    List<VacationReportDataEntity?>? data,
  }) = _VacationReportEntity;

  factory VacationReportEntity.fromJson(Map<String, dynamic> json) =>
      _$VacationReportEntityFromJson(json);
}

@freezed
class VacationReportDataEntity with _$VacationReportDataEntity {
  const factory VacationReportDataEntity({
    @JsonKey(name: 'hours_entitlement') int? hoursEntitlement,
    @JsonKey(name: 'days_entitlement') int? daysEntitlement,
    @JsonKey(name: 'additional_amount') int? additionalAmount,
    @JsonKey(name: 'total_over_time') int? totalOverTime,
    @JsonKey(name: 'hours_deduction') int? hoursDeduction,
    @JsonKey(name: 'days_deduction') int? daysDeduction,
    @JsonKey(name: 'deducted_amount') int? deductedAmount,
    @JsonKey(name: 'penalties_values') int? penaltiesValues,
    @JsonKey(name: 'total_deduction') int? totalDeduction,
    @JsonKey(name: 'loan_deduct') int? loanDeduct,
    @JsonKey(name: 'traffic_viola') int? trafficViola,
    @JsonKey(name: 'insurance_deduct') int? insuranceDeduct,
    @JsonKey(name: 'basic_salary') int? basicSalary,
    @JsonKey(name: 'total_allowance') int? totalAllowance,
    @JsonKey(name: 'net_salary') int? netSalary,
    dynamic notes,
    @JsonKey(name: 'year_month') String? yearMonth,
    @JsonKey(name: 'year_month_translated') String? yearMonthTranslated,
  }) = _VacationReportDataEntity;

  factory VacationReportDataEntity.fromJson(Map<String, dynamic> json) =>
      _$VacationReportDataEntityFromJson(json);
}
