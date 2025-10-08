import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_form_request_model.freezed.dart';

part 'task_form_request_model.g.dart';

@freezed
abstract class TaskFormRequestModel with _$TaskFormRequestModel {
  const factory TaskFormRequestModel({
    @JsonKey(name: 'task_id') int? taskId,
    @JsonKey(name: 'stage_id') int? stageId,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'priority') String? priority,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'comment_id') int? commentId,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'mentionedUsersId') @Default([]) List<int> mentionedUsersId,
  }) = _TaskFormRequestModel;

  factory TaskFormRequestModel.fromJson(Map<String, Object?> json) =>
      _$TaskFormRequestModelFromJson(json);

  factory TaskFormRequestModel.updateUserInfo({
    @JsonKey(name: 'task_id') required int taskId,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'description') required String description,
    @JsonKey(name: 'priority') required String priority,
    @JsonKey(name: 'start_date') required String? startDate,
    @JsonKey(name: 'end_date') required String? endDate,
  }) {
    return TaskFormRequestModel(
      taskId: taskId,
      name: name,
      description: description,
      priority: priority,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
