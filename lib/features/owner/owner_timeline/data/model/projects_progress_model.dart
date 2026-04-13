import 'package:freezed_annotation/freezed_annotation.dart';

part 'projects_progress_model.freezed.dart';

part 'projects_progress_model.g.dart';

@freezed
abstract class ProjectsProgressModel with _$ProjectsProgressModel {
  const factory ProjectsProgressModel({
    String? status,
    String? message,
    List<ProjectsProgressModelData>? data,
  }) = _ProjectsProgressModel;

  factory ProjectsProgressModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectsProgressModelFromJson(json);
}

@freezed
abstract class ProjectsProgressModelData with _$ProjectsProgressModelData {
  const factory ProjectsProgressModelData({
    int? id,
    String? name,
    dynamic description,
    int? totalTasks,
    int? completedTasks,
    double? completionPercentage,
  }) = _ProjectsProgressModelData;

  factory ProjectsProgressModelData.fromJson(Map<String, dynamic> json) =>
      _$ProjectsProgressModelDataFromJson(json);
}
