import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_task_data_model.freezed.dart';

part 'get_task_data_model.g.dart';

@freezed
abstract class GetTaskDataModel with _$GetTaskDataModel {
  const factory GetTaskDataModel({
    String? status,
    String? message,
    GetTaskDataModelData? data,
  }) = _GetTaskDataModel;

  factory GetTaskDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetTaskDataModelFromJson(json);
}

@freezed
abstract class GetTaskDataModelData with _$GetTaskDataModelData {
  const factory GetTaskDataModelData({
    List<GetTaskDataModelDataProjects?>? projects,
    List<GetTaskDataModelDataUsers?>? users,
   @Default([]) List<GetTaskDataModelDataPriorities?> priorities,
  }) = _GetTaskDataModelData;

  factory GetTaskDataModelData.fromJson(Map<String, dynamic> json) =>
      _$GetTaskDataModelDataFromJson(json);
}

@freezed
abstract class GetTaskDataModelDataProjects with _$GetTaskDataModelDataProjects {
  const factory GetTaskDataModelDataProjects({
    int? id,
    String? name,
    String? description,
    List<GetTaskDataModelDataProjectsStages?>? stages,
  }) = _GetTaskDataModelDataProjects;

  factory GetTaskDataModelDataProjects.fromJson(Map<String, dynamic> json) =>
      _$GetTaskDataModelDataProjectsFromJson(json);
}

@freezed
abstract class GetTaskDataModelDataProjectsStages
    with _$GetTaskDataModelDataProjectsStages {
  const factory GetTaskDataModelDataProjectsStages({
    int? id,
    String? name,
    String? description,
    String? color,
    String? category,
    int? position,
  }) = _GetTaskDataModelDataProjectsStages;

  factory GetTaskDataModelDataProjectsStages.fromJson(
    Map<String, dynamic> json,
  ) => _$GetTaskDataModelDataProjectsStagesFromJson(json);
}

@freezed
abstract class GetTaskDataModelDataUsers with _$GetTaskDataModelDataUsers {
  const factory GetTaskDataModelDataUsers({
    int? id,
    String? name,
    String? email,
    String? avatar,
    @JsonKey(name: 'employee_name_ar') String? employeeNameAr,
    @JsonKey(name: 'employee_name_en') String? employeeNameEn,
    @JsonKey(name: 'employee_no') int? employeeNo,
  }) = _GetTaskDataModelDataUsers;

  factory GetTaskDataModelDataUsers.fromJson(Map<String, dynamic> json) =>
      _$GetTaskDataModelDataUsersFromJson(json);
}

@freezed
abstract class GetTaskDataModelDataPriorities with _$GetTaskDataModelDataPriorities {
  const factory GetTaskDataModelDataPriorities({
    String? id,
    String? label,
    @JsonKey(name: 'label_en') String? labelEn,
    String? color,
    String? badge,
  }) = _GetTaskDataModelDataPriorities;

  factory GetTaskDataModelDataPriorities.fromJson(Map<String, dynamic> json) =>
      _$GetTaskDataModelDataPrioritiesFromJson(json);
}
