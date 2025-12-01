import 'package:freezed_annotation/freezed_annotation.dart';

part 'tasks_count_model.freezed.dart';

part 'tasks_count_model.g.dart';

@freezed
class TasksCountModel with _$TasksCountModel {
  const factory TasksCountModel({
    String? status,
    String? message,
    TasksCountModelData? data,
  }) = _TasksCountModel;

  factory TasksCountModel.fromJson(Map<String, dynamic> json) =>
      _$TasksCountModelFromJson(json);
}

@freezed
class TasksCountModelData with _$TasksCountModelData {
  const factory TasksCountModelData({
    @JsonKey(name: 'not_started') int? notStarted,
    int? active,
    int? closed,
  }) = _TasksCountModelData;

  factory TasksCountModelData.fromJson(Map<String, dynamic> json) =>
      _$TasksCountModelDataFromJson(json);
}
