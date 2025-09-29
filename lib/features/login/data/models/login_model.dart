import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_model.freezed.dart';

part 'login_model.g.dart';

@freezed
class LoginModel with _$LoginModel {
  const factory LoginModel({
    int? status,
    String? messages,
    @JsonKey(name: 'access_token') String? accessToken,
    @JsonKey(name: 'token_type') String? tokenType,
    LoginDataModel? data,
  }) = _LoginModel;

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);
}

@freezed
class LoginDataModel with _$LoginDataModel {
  const factory LoginDataModel({
    int? id,
    String? nameAr,
    String? nameEn,
    String? companyNameAr,
    String? companyNameEn,
    int? companyId,
    String? username,
    String? phone,
    String? email,
    String? address,
    String? employeeType,
    String? jobNameAr,
    String? jobNameEn,
    String? countryNameAr,
    String? countryNameEn,
    int? shiftNumber,
    int? empType,
    int? allowBreaks,
    int? allowFingerprintVerification,
    int? allowChangeLocations,
    dynamic deviceIp,
  }) = _LoginDataModel;

  factory LoginDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoginDataModelFromJson(json);
}
