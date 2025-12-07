import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';

part 'filter_sales_model.freezed.dart';

part 'filter_sales_model.g.dart';

@freezed
abstract class FilterSalesModel with _$FilterSalesModel {
  const factory FilterSalesModel({
    @JsonKey(name: 'paymentMethod')
    @Default([])
    List<PaymentMethod> paymentMethod,
    @JsonKey(name: 'branches') @Default([]) List<BranchesModel> branches,
    @JsonKey(name: 'customers') @Default([]) List<Customers> customers,
    @JsonKey(name: 'salesmans') @Default([]) List<Salesmans> salesmans,
  }) = _FilterSalesModel;

  factory FilterSalesModel.fromJson(Map<String, Object?> json) =>
      _$FilterSalesModelFromJson(json);
}

@freezed
abstract class Salesmans with _$Salesmans {
  const factory Salesmans({
    @JsonKey(name: 'Sup_No') @Default(0) int SupNo,
    @JsonKey(name: 'name') @Default('') String name,
  }) = _Salesmans;

  factory Salesmans.fromJson(Map<String, Object?> json) =>
      _$SalesmansFromJson(json);
}

@freezed
abstract class Customers with _$Customers {
  const factory Customers({
    @JsonKey(name: 'Cstm_No') @Default(0) int CstmNo,
    @JsonKey(name: 'name') @Default('') String name,
  }) = _Customers;

  factory Customers.fromJson(Map<String, Object?> json) =>
      _$CustomersFromJson(json);
}

@freezed
abstract class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod({
    @JsonKey(name: 'label') @Default('') String label,
    @JsonKey(name: 'value') @Default(0) int value,
  }) = _PaymentMethod;

  factory PaymentMethod.fromJson(Map<String, Object?> json) =>
      _$PaymentMethodFromJson(json);
}
