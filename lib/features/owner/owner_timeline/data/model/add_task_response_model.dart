import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_task_response_model.freezed.dart';

part 'add_task_response_model.g.dart';

@freezed
abstract class AddTaskResponseModel with _$AddTaskResponseModel {
  const factory AddTaskResponseModel({
    String? status,
    String? message,
    AddTaskResponseModelData? data,
  }) = _AddTaskResponseModel;

  factory AddTaskResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddTaskResponseModelFromJson(json);
}

@freezed
abstract class AddTaskResponseModelData with _$AddTaskResponseModelData {
  const factory AddTaskResponseModelData({
    int? id,
    int? companyId,
    String? name,
    String? description,
    bool? private,
    String? startDate,
    String? endDate,
    List<AddTaskResponseModelDataStages?>? stages,
    dynamic moduleId,
    dynamic moduleType,
  }) = _AddTaskResponseModelData;

  factory AddTaskResponseModelData.fromJson(Map<String, dynamic> json) =>
      _$AddTaskResponseModelDataFromJson(json);
}

@freezed
abstract class AddTaskResponseModelDataStages with _$AddTaskResponseModelDataStages {
  const factory AddTaskResponseModelDataStages({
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
  }) = _AddTaskResponseModelDataStages;

  factory AddTaskResponseModelDataStages.fromJson(Map<String, dynamic> json) =>
      _$AddTaskResponseModelDataStagesFromJson(json);
}
