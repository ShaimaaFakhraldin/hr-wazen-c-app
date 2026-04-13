import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_company_model.freezed.dart';

part 'owner_company_model.g.dart';

@freezed
abstract class OwnerCompanyModel with _$OwnerCompanyModel {
  const factory OwnerCompanyModel({
    int? status,
    String? message,
    OwnerCompanyModelData? data,
  }) = _OwnerCompanyModel;

  factory OwnerCompanyModel.fromJson(Map<String, dynamic> json) =>
      _$OwnerCompanyModelFromJson(json);
}

@freezed
abstract class OwnerCompanyModelData with _$OwnerCompanyModelData {
  const factory OwnerCompanyModelData({
   @Default([]) List<OwnerCompanyModelDataCompanies> companies,
  }) = _OwnerCompanyModelData;

  factory OwnerCompanyModelData.fromJson(Map<String, dynamic> json) =>
      _$OwnerCompanyModelDataFromJson(json);
}

@freezed
abstract class OwnerCompanyModelDataCompanies with _$OwnerCompanyModelDataCompanies {
  const factory OwnerCompanyModelDataCompanies({
    int? id,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_name_ar') String? companyNameAr,
    @JsonKey(name: 'company_name_en') String? companyNameEn,
    @JsonKey(name: 'image_path') String? imagePath,
    @JsonKey(name: 'locale_name') dynamic localeName,
  }) = _OwnerCompanyModelDataCompanies;

  factory OwnerCompanyModelDataCompanies.fromJson(Map<String, dynamic> json) =>
      _$OwnerCompanyModelDataCompaniesFromJson(json);
}
