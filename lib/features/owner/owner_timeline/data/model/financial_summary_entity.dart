import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_summary_entity.freezed.dart';

part 'financial_summary_entity.g.dart';

@freezed
abstract class FinancialSummaryEntity with _$FinancialSummaryEntity {

  const factory FinancialSummaryEntity(
      {String? status, String? message, FinancialSummaryEntityData? data,}) = _FinancialSummaryEntity;

  factory FinancialSummaryEntity.fromJson(Map<String, dynamic> json) =>
      _$FinancialSummaryEntityFromJson(json);
}

@freezed
abstract class FinancialSummaryEntityData with _$FinancialSummaryEntityData {

  const factory FinancialSummaryEntityData(
      {FinancialSummaryEntityDataSales? sales, FinancialSummaryEntityDataPurchases? purchases, FinancialSummaryEntityDataProfit? profit,}) = _FinancialSummaryEntityData;

  factory FinancialSummaryEntityData.fromJson(Map<String, dynamic> json) =>
      _$FinancialSummaryEntityDataFromJson(json);
}

@freezed
abstract class FinancialSummaryEntityDataSales with _$FinancialSummaryEntityDataSales {

  const factory FinancialSummaryEntityDataSales(
      {@JsonKey(name: 'current_week') int? currentWeek, @JsonKey(
          name: 'current_week_test') int? currentWeekTest, @JsonKey(
          name: 'last_week') int? lastWeek, @JsonKey(
          name: 'difference_percent') int? differencePercent, @JsonKey(
          name: 'avg_daily_sales') int? avgDailySales, @JsonKey(
          name: 'today_sales') int? todaySales, int? percent,}) = _FinancialSummaryEntityDataSales;

  factory FinancialSummaryEntityDataSales.fromJson(Map<String, dynamic> json) =>
      _$FinancialSummaryEntityDataSalesFromJson(json);
}

@freezed
abstract class FinancialSummaryEntityDataPurchases
    with _$FinancialSummaryEntityDataPurchases {

  const factory FinancialSummaryEntityDataPurchases(
      {@JsonKey(name: 'current_week') int? currentWeek, @JsonKey(
          name: 'current_week_test') int? currentWeekTest, @JsonKey(
          name: 'last_week') int? lastWeek, @JsonKey(
          name: 'difference_percent') int? differencePercent, int? percent,}) = _FinancialSummaryEntityDataPurchases;

  factory FinancialSummaryEntityDataPurchases.fromJson(
      Map<String, dynamic> json) =>
      _$FinancialSummaryEntityDataPurchasesFromJson(json);
}

@freezed
abstract class FinancialSummaryEntityDataProfit with _$FinancialSummaryEntityDataProfit {

  const factory FinancialSummaryEntityDataProfit(
      {@JsonKey(name: 'current_week') int? currentWeek, @JsonKey(
          name: 'last_week') int? lastWeek, @JsonKey(
          name: 'difference_percent') int? differencePercent,}) = _FinancialSummaryEntityDataProfit;

  factory FinancialSummaryEntityDataProfit.fromJson(
      Map<String, dynamic> json) =>
      _$FinancialSummaryEntityDataProfitFromJson(json);
}
