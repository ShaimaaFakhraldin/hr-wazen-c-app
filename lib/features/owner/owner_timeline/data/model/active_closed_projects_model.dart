import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_closed_projects_model.freezed.dart';

part 'active_closed_projects_model.g.dart';

@freezed
abstract class ActiveClosedProjectsModel with _$ActiveClosedProjectsModel {
  const factory ActiveClosedProjectsModel({
    String? status,
    String? message,
    ActiveClosedProjectsModelData? data,
  }) = _ActiveClosedProjectsModel;

  factory ActiveClosedProjectsModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveClosedProjectsModelFromJson(json);
}

@freezed
abstract class ActiveClosedProjectsModelData with _$ActiveClosedProjectsModelData {
  const factory ActiveClosedProjectsModelData({
    @JsonKey(name: 'active_count') int? activeCount,
    @JsonKey(name: 'closed_count') int? closedCount,
    List<ActiveClosedProjectsModelDataList>? list,
  }) = _ActiveClosedProjectsModelData;

  factory ActiveClosedProjectsModelData.fromJson(Map<String, dynamic> json) =>
      _$ActiveClosedProjectsModelDataFromJson(json);
}

@freezed
abstract class ActiveClosedProjectsModelDataList
    with _$ActiveClosedProjectsModelDataList {
  const factory ActiveClosedProjectsModelDataList({
    int? id,
    String? name,
    dynamic description,
    int? totalTasks,
    int? completedTasks,
    int? completionPercentage,
    String? status,
    List<ActiveClosedProjectsModelDataListStages>? stages,
  }) = _ActiveClosedProjectsModelDataList;

  factory ActiveClosedProjectsModelDataList.fromJson(
    Map<String, dynamic> json,
  ) => _$ActiveClosedProjectsModelDataListFromJson(json);
}

@freezed
abstract class ActiveClosedProjectsModelDataListStages
    with _$ActiveClosedProjectsModelDataListStages {
  const factory ActiveClosedProjectsModelDataListStages({
    int? id,
    String? name,
    String? description,
    String? color,
    String? category,
    int? position,
    List<ActiveClosedProjectsModelDataListStagesTasks>? tasks,
  }) = _ActiveClosedProjectsModelDataListStages;

  factory ActiveClosedProjectsModelDataListStages.fromJson(
    Map<String, dynamic> json,
  ) => _$ActiveClosedProjectsModelDataListStagesFromJson(json);
}

@freezed
abstract class ActiveClosedProjectsModelDataListStagesTasks
    with _$ActiveClosedProjectsModelDataListStagesTasks {
  const factory ActiveClosedProjectsModelDataListStagesTasks({
    int? id,
    String? name,
    String? description,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? priority,
    int? position,
    @JsonKey(name: 'created_by')
    ActiveClosedProjectsModelDataListStagesTasksCreatedBy? createdBy,
    List<ActiveClosedProjectsModelDataListStagesTasksAssignees?>? assignees,
  }) = _ActiveClosedProjectsModelDataListStagesTasks;

  factory ActiveClosedProjectsModelDataListStagesTasks.fromJson(
    Map<String, dynamic> json,
  ) => _$ActiveClosedProjectsModelDataListStagesTasksFromJson(json);
}

@freezed
abstract class ActiveClosedProjectsModelDataListStagesTasksCreatedBy
    with _$ActiveClosedProjectsModelDataListStagesTasksCreatedBy {
  const factory ActiveClosedProjectsModelDataListStagesTasksCreatedBy({
    int? id,
    String? name,
  }) = _ActiveClosedProjectsModelDataListStagesTasksCreatedBy;

  factory ActiveClosedProjectsModelDataListStagesTasksCreatedBy.fromJson(
    Map<String, dynamic> json,
  ) => _$ActiveClosedProjectsModelDataListStagesTasksCreatedByFromJson(json);
}

@freezed
abstract class ActiveClosedProjectsModelDataListStagesTasksAssignees
    with _$ActiveClosedProjectsModelDataListStagesTasksAssignees {
  const factory ActiveClosedProjectsModelDataListStagesTasksAssignees({
    int? id,
    String? name,
  }) = _ActiveClosedProjectsModelDataListStagesTasksAssignees;

  factory ActiveClosedProjectsModelDataListStagesTasksAssignees.fromJson(
    Map<String, dynamic> json,
  ) => _$ActiveClosedProjectsModelDataListStagesTasksAssigneesFromJson(json);
}
