import 'package:freezed_annotation/freezed_annotation.dart';

part 'credits_rate_model.freezed.dart';

part 'credits_rate_model.g.dart';

@freezed
abstract class CreditsRateModel with _$CreditsRateModel {
  const factory CreditsRateModel({
    int? status,
    CreditsRateModelData? data,
  }) = _CreditsRateModel;

  factory CreditsRateModel.fromJson(Map<String, dynamic> json) =>
      _$CreditsRateModelFromJson(json);
}

@freezed
abstract class CreditsRateModelData with _$CreditsRateModelData {
  const factory CreditsRateModelData({
    @JsonKey(name: 'accepted_docs') int? acceptedDocs,
    @JsonKey(name: 'accepted_percent') int? acceptedPercent,
    @JsonKey(name: 'rejected_docs') int? rejectedDocs,
    @JsonKey(name: 'rejected_percent') int? rejectedPercent,
    @JsonKey(name: 'pending_docs') int? pendingDocs,
    @JsonKey(name: 'pending_percent') int? pendingPercent,
  }) = _CreditsRateModelData;

  factory CreditsRateModelData.fromJson(Map<String, dynamic> json) =>
      _$CreditsRateModelDataFromJson(json);
}
