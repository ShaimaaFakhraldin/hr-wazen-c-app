import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_entity.freezed.dart';

part 'login_entity.g.dart';

@freezed
class LoginEntity with _$LoginEntity {
  const factory LoginEntity({
    int? status,
    String? messages,
    @JsonKey(name: 'access_token') String? accessToken,
    @JsonKey(name: 'token_type') String? tokenType,
    LoginDataEntity? data,
  }) = _LoginEntity;

  factory LoginEntity.fromJson(Map<String, dynamic> json) =>
      _$LoginEntityFromJson(json);
}

@freezed
class LoginDataEntity with _$LoginDataEntity {
  const factory LoginDataEntity({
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
  }) = _LoginDataEntity;

  factory LoginDataEntity.fromJson(Map<String, dynamic> json) =>
      _$LoginDataEntityFromJson(json);
}
