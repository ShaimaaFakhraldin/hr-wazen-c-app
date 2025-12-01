import 'package:freezed_annotation/freezed_annotation.dart';

part 'sales_model.freezed.dart';

part 'sales_model.g.dart';

@freezed
abstract class SalesModel with _$SalesModel {
  const factory SalesModel({
    @JsonKey(name: 'Doc_No') @Default(0) int DocNo,
    @JsonKey(name: 'Doc_Dt') @Default('') String DocDt,
    @JsonKey(name: 'paymentMethod') @Default('') String paymentMethod,
    @JsonKey(name: 'customerName') @Default('') String customerName,
    @JsonKey(name: 'salesmanName') @Default('') String salesmanName,
    @JsonKey(name: 'totalSales') @Default('') String totalSales,
    @JsonKey(name: 'totalDiscount') @Default('') String totalDiscount,
    @JsonKey(name: 'tax') @Default('') String tax,
    @JsonKey(name: 'net') @Default('') String net,
  }) = _SalesModel;

  factory SalesModel.fromJson(Map<String, Object?> json) =>
      _$SalesModelFromJson(json);
}
