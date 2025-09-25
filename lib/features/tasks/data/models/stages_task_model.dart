import 'package:freezed_annotation/freezed_annotation.dart';

part 'stages_task_model.freezed.dart';

part 'stages_task_model.g.dart';

@freezed
abstract class StagesTaskModel with _$StagesTaskModel {
  const factory StagesTaskModel({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'companyId') @Default(0) int companyId,
    @JsonKey(name: 'category') @Default('') String category,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'description') @Default('') String description,
    @JsonKey(name: 'isDefault') @Default(0) int isDefault,
    @JsonKey(name: 'position') @Default(0) int position,
    @JsonKey(name: 'color') @Default('') String color,
    @JsonKey(name: 'percentage') @Default(0) int percentage,
    @JsonKey(name: 'collapsed') @Default(false) bool collapsed,
  }) = _StagesTaskModel;

  factory StagesTaskModel.fromJson(Map<String, Object?> json) =>
      _$StagesTaskModelFromJson(json);
}
