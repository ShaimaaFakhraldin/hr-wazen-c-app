import 'package:freezed_annotation/freezed_annotation.dart';

part 'faq_model.freezed.dart';

part 'faq_model.g.dart';

@freezed
abstract class FaqModel with _$FaqModel {
  const factory FaqModel({
    int? status,
    @Default([]) List<FaqModelData> data,
  }) = _FaqModel;

  factory FaqModel.fromJson(Map<String, dynamic> json) =>
      _$FaqModelFromJson(json);
}

@freezed
abstract class FaqModelData with _$FaqModelData {
  const factory FaqModelData({
    int? id,
    String? type,
    String? question,
    String? answer,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _FaqModelData;

  factory FaqModelData.fromJson(Map<String, dynamic> json) =>
      _$FaqModelDataFromJson(json);
}
