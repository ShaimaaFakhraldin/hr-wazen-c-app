import 'package:freezed_annotation/freezed_annotation.dart';

part 'tasks_count_model.freezed.dart';

part 'tasks_count_model.g.dart';

@freezed
abstract class TasksCountModel with _$TasksCountModel {
  const factory TasksCountModel({
    String? status,
    String? message,
    TasksCountModelData? data,
  }) = _TasksCountModel;

  factory TasksCountModel.fromJson(Map<String, dynamic> json) =>
      _$TasksCountModelFromJson(json);
}

@freezed
abstract class TasksCountModelData with _$TasksCountModelData {
  const factory TasksCountModelData({
    @JsonKey(name: 'not_started') int? notStarted,
    @JsonKey(name: 'not_started_percent') int? notStartedPercent,
    int? active,
    @JsonKey(name: 'active_percent') int? activePercent,
    int? closed,
    @JsonKey(name: 'closed_percent') int? closePercent,


  }) = _TasksCountModelData;

  factory TasksCountModelData.fromJson(Map<String, dynamic> json) =>
      _$TasksCountModelDataFromJson(json);
}
