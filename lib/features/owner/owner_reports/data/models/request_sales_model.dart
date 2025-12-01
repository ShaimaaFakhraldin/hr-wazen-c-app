import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_sales_model.freezed.dart';

part 'request_sales_model.g.dart';

@freezed
abstract class RequestSalesModel with _$RequestSalesModel {
  const factory RequestSalesModel({
    @JsonKey(name: 'page') @Default(0) int page,
    @JsonKey(name: 'per_page') @Default(0) int perPage,
    @JsonKey(name: 'fromDate') @Default('') String fromDate,
    @JsonKey(name: 'toDate') @Default('') String toDate,
    @JsonKey(name: 'branchNos') @Default([]) List<dynamic> branchNos,
    @JsonKey(name: 'customerId') dynamic customerId,
    @JsonKey(name: 'salesmanId') dynamic salesmanId,
    @JsonKey(name: 'paymentMethod') dynamic paymentMethod,
  }) = _RequestSalesModel;

  factory RequestSalesModel.fromJson(Map<String, Object?> json) =>
      _$RequestSalesModelFromJson(json);
}
