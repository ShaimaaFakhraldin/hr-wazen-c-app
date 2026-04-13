import 'package:freezed_annotation/freezed_annotation.dart';

part 'localization_model.freezed.dart';
part 'localization_model.g.dart';

@freezed
abstract class LocalizationModel with _$LocalizationModel {
  const factory LocalizationModel({
    required String language,
    required String code,
    required String flag,
  }) = _LocalizationModel;

  factory LocalizationModel.fromJson(Map<String, Object?> json) =>
      _$LocalizationModelFromJson(json);
}
