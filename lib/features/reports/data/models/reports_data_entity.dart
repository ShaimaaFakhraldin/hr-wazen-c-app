import 'dart:ffi';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports/data/models/report_item_interface.dart';

part 'reports_data_entity.freezed.dart';

part 'reports_data_entity.g.dart';

@freezed
class ReportsDataEntity with _$ReportsDataEntity {
  const factory ReportsDataEntity({
    int? status,
    List<ReportsDataDataEntity>? data,
  }) = _ReportsDataEntity;

  factory ReportsDataEntity.fromJson(Map<String, dynamic> json) =>
      _$ReportsDataEntityFromJson(json);
}

@freezed
abstract class ReportsDataDataEntity with _$ReportsDataDataEntity   {
  const factory ReportsDataDataEntity({
    @JsonKey(name: 'attend_and_departure') int? attendAndDeparture,
    @JsonKey(name: 'absence_days') int? absenceDays,
    @JsonKey(name: 'year_month') String? yearMonth,
    @JsonKey(name: 'year_month_translated') String? yearMonthTranslated,
    int? days,
    @JsonKey(name: 'delay_hours') int? delayHours,
    @JsonKey(name: 'leave_balance') int? leaveBalance,
    @JsonKey(name: 'vacations_days_count') int? vacationsDaysCount,
    @JsonKey(name: 'name') String? name,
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
    @JsonKey(name: 'decisions_max_hours') int? decisionsMaxHours,
    @JsonKey(name: 'decisions_hours') double? decisionsHours,


    dynamic notes,
  }) = _ReportsDataDataEntity;

  factory ReportsDataDataEntity.fromJson(Map<String, dynamic> json) =>
      _$ReportsDataDataEntityFromJson(json);


}
// extension ReportsDataDataEntityX on ReportsDataDataEntity {
//   @override
//   Map<String, dynamic> toMap() {
//     return {
//       "Year/Month": yearMonthTranslated ?? yearMonth ?? "-",
//       "Attend & Departure": attendAndDeparture?.toString() ?? "-",
//       "Absence Days": absenceDays?.toString() ?? "-",
//       "Days": days?.toString() ?? "-",
//       "Delay Hours": delayHours?.toString() ?? "-",
//     };
//   }
// }