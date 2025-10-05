import 'package:freezed_annotation/freezed_annotation.dart';

part 'created_by_model.freezed.dart';

part 'created_by_model.g.dart';

@freezed
abstract class CreatedByModel with _$CreatedByModel {
  const factory CreatedByModel({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'username') @Default('') String username,
    @JsonKey(name: 'email') @Default('') String email,
    @JsonKey(name: 'avatarUrl') @Default('') String avatarUrl,
  }) = _CreatedByModel;

  factory CreatedByModel.fromJson(Map<String, Object?> json) =>
      _$CreatedByModelFromJson(json);
}
