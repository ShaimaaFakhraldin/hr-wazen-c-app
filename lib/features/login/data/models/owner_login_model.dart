import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_login_model.freezed.dart';

part 'owner_login_model.g.dart';

@freezed
class OwnerLoginModel with _$OwnerLoginModel {
  const factory OwnerLoginModel({
    int? status,
    String? token,
    String? message,
    OwnerLoginModelCompany? company,
    String? username,
    OwnerLoginModelUser? user,
  }) = _OwnerLoginModel;

  factory OwnerLoginModel.fromJson(Map<String, dynamic> json) =>
      _$OwnerLoginModelFromJson(json);
}

@freezed
class OwnerLoginModelCompany with _$OwnerLoginModelCompany {
  const factory OwnerLoginModelCompany({
    int? id,
    int? no,
    String? name,
    @JsonKey(name: 'name_ar') String? nameAr,
    @JsonKey(name: 'name_en') String? nameEn,
    String? image,
    String? tel,
    String? taxNo,
    String? crNo,
    int? taxExtraPrct,
    OwnerLoginModelCompanyRentalsettings? rentalsettings,
  }) = _OwnerLoginModelCompany;

  factory OwnerLoginModelCompany.fromJson(Map<String, dynamic> json) =>
      _$OwnerLoginModelCompanyFromJson(json);
}

@freezed
class OwnerLoginModelCompanyRentalsettings
    with _$OwnerLoginModelCompanyRentalsettings {
  const factory OwnerLoginModelCompanyRentalsettings({
    dynamic id,
    @JsonKey(name: 'cmp_no') dynamic cmpNo,
    @JsonKey(name: 'is_rental') int? isRental,
    @JsonKey(name: 'grace_free_after_payment_minutes')
    int? graceFreeAfterPaymentMinutes,
    @JsonKey(name: 'grace_after_rental_end_minutes')
    int? graceAfterRentalEndMinutes,
    @JsonKey(name: 'exchange_grace') int? exchangeGrace,
  }) = _OwnerLoginModelCompanyRentalsettings;

  factory OwnerLoginModelCompanyRentalsettings.fromJson(
    Map<String, dynamic> json,
  ) => _$OwnerLoginModelCompanyRentalsettingsFromJson(json);
}

@freezed
class OwnerLoginModelUser with _$OwnerLoginModelUser {
  const factory OwnerLoginModelUser({
    int? id,
    String? username,
    String? email,
    dynamic mobile,
    String? name,
    String? type,
    @JsonKey(name: 'user_type') String? userType,
  }) = _OwnerLoginModelUser;

  factory OwnerLoginModelUser.fromJson(Map<String, dynamic> json) =>
      _$OwnerLoginModelUserFromJson(json);
}
