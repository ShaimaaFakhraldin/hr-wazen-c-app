import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_table_model.freezed.dart';

part 'financial_table_model.g.dart';

@freezed
abstract class FinancialTableModel with _$FinancialTableModel {
  const factory FinancialTableModel({
    String? status,
    String? message,
    FinancialTableModelData? data,
  }) = _FinancialTableModel;

  factory FinancialTableModel.fromJson(Map<String, dynamic> json) =>
      _$FinancialTableModelFromJson(json);
}

@freezed
abstract class FinancialTableModelData with _$FinancialTableModelData {
  const factory FinancialTableModelData({
    FinancialTableModelDataSales? sales,
    FinancialTableModelDataPurchases? purchases,
    FinancialTableModelDataProfit? profit,
  }) = _FinancialTableModelData;

  factory FinancialTableModelData.fromJson(Map<String, dynamic> json) =>
      _$FinancialTableModelDataFromJson(json);
}

@freezed
abstract class FinancialTableModelDataSales with _$FinancialTableModelDataSales {
  const factory FinancialTableModelDataSales({
    @JsonKey(name: 'current_month') double? currentMonth,
    @JsonKey(name: 'last_month') int? lastMonth,
    @JsonKey(name: 'difference_percent') int? differencePercent,
  }) = _FinancialTableModelDataSales;

  factory FinancialTableModelDataSales.fromJson(Map<String, dynamic> json) =>
      _$FinancialTableModelDataSalesFromJson(json);
}

@freezed
abstract class FinancialTableModelDataPurchases with _$FinancialTableModelDataPurchases {
  const factory FinancialTableModelDataPurchases({
    @JsonKey(name: 'current_month') int? currentMonth,
    @JsonKey(name: 'last_month') int? lastMonth,
    @JsonKey(name: 'difference_percent') int? differencePercent,
  }) = _FinancialTableModelDataPurchases;

  factory FinancialTableModelDataPurchases.fromJson(
    Map<String, dynamic> json,
  ) => _$FinancialTableModelDataPurchasesFromJson(json);
}

@freezed
abstract class FinancialTableModelDataProfit with _$FinancialTableModelDataProfit {
  const factory FinancialTableModelDataProfit({
    @JsonKey(name: 'current_month') double? currentMonth,
    @JsonKey(name: 'last_month') int? lastMonth,
    @JsonKey(name: 'difference_percent') int? differencePercent,
  }) = _FinancialTableModelDataProfit;

  factory FinancialTableModelDataProfit.fromJson(Map<String, dynamic> json) =>
      _$FinancialTableModelDataProfitFromJson(json);
}
