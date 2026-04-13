import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_data_info.freezed.dart';

part 'owner_data_info.g.dart';

@freezed
abstract class OwnerDataInfo with _$OwnerDataInfo {
  const factory OwnerDataInfo({
    int? status,
    String? message,
    OwnerDataInfoData? data,
  }) = _OwnerDataInfo;

  factory OwnerDataInfo.fromJson(Map<String, dynamic> json) =>
      _$OwnerDataInfoFromJson(json);
}

@freezed
abstract class OwnerDataInfoData with _$OwnerDataInfoData {
  const factory OwnerDataInfoData({
    int? id,
    String? username,
    String? email,
    dynamic mobile,
    @JsonKey(name: 'first_name') dynamic firstName,
    @JsonKey(name: 'last_name') dynamic lastName,
    @JsonKey(name: 'last_login') String? lastLogin,
    String? role,
    @JsonKey(name: 'user_type') String? userType,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_name') String? companyName,
    @JsonKey(name: 'company_name_ar') String? companyNameAr,
    @JsonKey(name: 'company_name_en') String? companyNameEn,
    @JsonKey(name: 'company_image') String? companyImage,
    String? image,
    @JsonKey(name: 'company_tel') String? companyTel,
    @JsonKey(name: 'company_address') dynamic companyAddress,
  }) = _OwnerDataInfoData;

  factory OwnerDataInfoData.fromJson(Map<String, dynamic> json) =>
      _$OwnerDataInfoDataFromJson(json);
}
