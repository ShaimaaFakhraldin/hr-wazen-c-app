import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_model.freezed.dart';

part 'login_model.g.dart';

@freezed
abstract class LoginModel with _$LoginModel {
  const factory LoginModel({
    int? status,
    String? message,
    @JsonKey(name: 'access_token') String? accessToken,
    @JsonKey(name: 'login_type') String? loginType,
    @JsonKey(name: 'token_type') String? tokenType,
    @JsonKey(name: 'data') UserModel? data,
  }) = _LoginModel;

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);
}

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    int? id,
    @JsonKey(name: 'operator_id') int? operatorId,
    String? nameAr,
    String? nameEn,
    String? image,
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
    String? avatar,
    int? allowBreaks,
    int? allowFingerprintVerification,
    int? allowChangeLocations,
    bool? allow_toggle,
    dynamic deviceIp,
    String? role,
    int? user_id,
    int? employee_id,

  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
