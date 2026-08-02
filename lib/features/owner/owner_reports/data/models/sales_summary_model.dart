import 'package:freezed_annotation/freezed_annotation.dart';

part 'sales_summary_model.freezed.dart';
part 'sales_summary_model.g.dart';

@freezed
abstract class SalesSummaryModel with _$SalesSummaryModel {
  const factory SalesSummaryModel({
    @JsonKey(name: 'cashTotal') @Default('0') String cashTotal,
    @JsonKey(name: 'deferredTotal') @Default('0') String deferredTotal,
  }) = _SalesSummaryModel;

  factory SalesSummaryModel.fromJson(Map<String, Object?> json) =>
      _$SalesSummaryModelFromJson(json);
}
