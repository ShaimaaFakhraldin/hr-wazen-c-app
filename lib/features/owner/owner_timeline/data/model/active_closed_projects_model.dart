import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_closed_projects_model.freezed.dart';

part 'active_closed_projects_model.g.dart';

@freezed
class ActiveClosedProjectsModel with _$ActiveClosedProjectsModel {
  const factory ActiveClosedProjectsModel({
    String? status,
    String? message,
    ActiveClosedProjectsModelData? data,
  }) = _ActiveClosedProjectsModel;

  factory ActiveClosedProjectsModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveClosedProjectsModelFromJson(json);
}

@freezed
class ActiveClosedProjectsModelData with _$ActiveClosedProjectsModelData {
  const factory ActiveClosedProjectsModelData({
    @JsonKey(name: 'active_count') int? activeCount,
    @JsonKey(name: 'closed_count') int? closedCount,
    List<ActiveClosedProjectsModelDataList>? list,
  }) = _ActiveClosedProjectsModelData;

  factory ActiveClosedProjectsModelData.fromJson(Map<String, dynamic> json) =>
      _$ActiveClosedProjectsModelDataFromJson(json);
}

@freezed
class ActiveClosedProjectsModelDataList
    with _$ActiveClosedProjectsModelDataList {
  const factory ActiveClosedProjectsModelDataList({
    int? id,
    String? name,
    dynamic description,
    int? totalTasks,
    int? completedTasks,
    double? completionPercentage,
    String? status,
  }) = _ActiveClosedProjectsModelDataList;

  factory ActiveClosedProjectsModelDataList.fromJson(
    Map<String, dynamic> json,
  ) => _$ActiveClosedProjectsModelDataListFromJson(json);
}
