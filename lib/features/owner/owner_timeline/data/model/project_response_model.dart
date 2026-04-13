import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_response_model.freezed.dart';

part 'project_response_model.g.dart';

@freezed
abstract class ProjectResponseModel with _$ProjectResponseModel {
  const factory ProjectResponseModel({
    String? status,
    String? message,
    ProjectResponseModelData? data,
  }) = _ProjectResponseModel;

  factory ProjectResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectResponseModelFromJson(json);
}

@freezed
abstract class ProjectResponseModelData with _$ProjectResponseModelData {
  const factory ProjectResponseModelData({
    int? id,
    int? companyId,
    String? name,
    String? description,
    bool? private,
    String? startDate,
    String? endDate,
    List<ProjectResponseModelDataStages?>? stages,
    dynamic moduleId,
    dynamic moduleType,
  }) = _ProjectResponseModelData;

  factory ProjectResponseModelData.fromJson(Map<String, dynamic> json) =>
      _$ProjectResponseModelDataFromJson(json);
}

@freezed
abstract class ProjectResponseModelDataStages with _$ProjectResponseModelDataStages {
  const factory ProjectResponseModelDataStages({
    int? id,
    int? companyId,
    String? category,
    dynamic projectId,
    String? name,
    String? description,
    int? isDefault,
    int? position,
    String? color,
    int? percentage,
    bool? collapsed,
    dynamic tasksCount,
    bool? hasCriteria,
  }) = _ProjectResponseModelDataStages;

  factory ProjectResponseModelDataStages.fromJson(Map<String, dynamic> json) =>
      _$ProjectResponseModelDataStagesFromJson(json);
}
