import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/tasks/data/models/stages_task_model.dart';

part 'project_model.freezed.dart';

part 'project_model.g.dart';

@freezed
abstract class ProjectModel with _$ProjectModel {
  const factory ProjectModel({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'companyId') @Default(0) int companyId,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'private') @Default(false) bool private,
    @JsonKey(name: 'stages') @Default([]) List<StagesTaskModel> stages,
  }) = _ProjectModel;

  factory ProjectModel.fromJson(Map<String, Object?> json) =>
      _$ProjectModelFromJson(json);
}
