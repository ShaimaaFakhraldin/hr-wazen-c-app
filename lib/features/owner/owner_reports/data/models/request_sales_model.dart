import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'request_sales_model.freezed.dart';

part 'request_sales_model.g.dart';

String _formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

@freezed
abstract class RequestSalesModel with _$RequestSalesModel {
  const factory RequestSalesModel({
    required String fromDate,
    required String toDate,
    @JsonKey(name: 'branchNos') required List<int?> branchNos,
    @JsonKey(name: 'customerId') required int? customerId,
    @JsonKey(name: 'salesmanId') required int? salesmanId,
    @JsonKey(name: 'paymentMethod') required int? paymentMethod,
    @JsonKey(name: 'page') @Default(1) int page,
    @JsonKey(name: 'per_page') @Default(15) int perPage,
    @JsonKey(name: 'reversed') @Default(false) bool reversed,
  }) = _RequestSalesModel;

  factory RequestSalesModel.fromJson(Map<String, Object?> json) =>
      _$RequestSalesModelFromJson(json);

  /// Factory for default values
  factory RequestSalesModel.createDefault({
    int page = 1,
    int perPage = 10,
    List<int?>? branchNos,
    int? customerId,
    int? salesmanId,
    int? paymentMethod,
    String? fromDate,
    String? toDate,
  }) {
    final now = DateTime.now();
    return RequestSalesModel(
      page: page,
      perPage: perPage,
      fromDate: fromDate ?? _formatDate(now.subtract(const Duration(days: 60))),
      toDate: toDate ?? _formatDate(now),
      branchNos: branchNos ?? [],
      customerId: customerId ?? 0,
      salesmanId: salesmanId ?? 0,
      paymentMethod: paymentMethod ?? 0,
    );
  }
}
