import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_task_model.freezed.dart';

part 'add_task_model.g.dart';

@freezed
abstract class AddTaskModel with _$AddTaskModel {
  const factory AddTaskModel({
    @JsonKey(name: 'project_id') int? projectId,
    String? title,
    String? description,
    List<int?>? assignees,
    @JsonKey(name: 'due_date') String? dueDate,
    String? priority,
    @JsonKey(name: 'stage_id') int? stageId,
  }) = _AddTaskModel;

  factory AddTaskModel.fromJson(Map<String, dynamic> json) =>
      _$AddTaskModelFromJson(json);
}
