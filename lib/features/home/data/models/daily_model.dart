import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_model.freezed.dart';

part 'daily_model.g.dart';

@freezed
class DailyModel with _$DailyModel {
  const factory DailyModel({
    DailyTaskModel? task,
    dynamic news,
    @JsonKey(name: 'pending_requests')
    DailyPendingRequestsModel? pendingRequests,
    @JsonKey(name: 'accepted_requests')
    DailyAcceptedRequestsModel? acceptedRequests,
    @JsonKey(name: 'rejected_requests')
    DailyRejectedRequestsModel? rejectedRequests,
  }) = _DailyModel;

  factory DailyModel.fromJson(Map<String, dynamic> json) =>
      _$DailyModelFromJson(json);
}

@freezed
class DailyTaskModel with _$DailyTaskModel {
  const factory DailyTaskModel({
    int? id,
    int? companyId,
    int? stageId,
    DailyTaskStageModel? stage,
    String? name,
    String? description,
    String? startDate,
    String? endDate,
    dynamic estimation,
    dynamic taskId,
    String? priority,
    dynamic trackTime,
    DailyTaskCreatedByModel? createdBy,
    int? position,
    dynamic color,
    String? createdAt,
    DailyTaskProjectModel? project,
  }) = _DailyTaskModel;

  factory DailyTaskModel.fromJson(Map<String, dynamic> json) =>
      _$DailyTaskModelFromJson(json);
}

@freezed
class DailyTaskStageModel with _$DailyTaskStageModel {
  const factory DailyTaskStageModel({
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
  }) = _DailyTaskStageModel;

  factory DailyTaskStageModel.fromJson(Map<String, dynamic> json) =>
      _$DailyTaskStageModelFromJson(json);
}

@freezed
class DailyTaskCreatedByModel with _$DailyTaskCreatedByModel {
  const factory DailyTaskCreatedByModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _DailyTaskCreatedByModel;

  factory DailyTaskCreatedByModel.fromJson(Map<String, dynamic> json) =>
      _$DailyTaskCreatedByModelFromJson(json);
}

@freezed
class DailyTaskProjectModel with _$DailyTaskProjectModel {
  const factory DailyTaskProjectModel({
    int? id,
    int? companyId,
    String? name,
    dynamic description,
    bool? private,
    dynamic startDate,
    dynamic endDate,
    List<DailyTaskProjectStagesModel?>? stages,
    dynamic moduleId,
    dynamic moduleType,
  }) = _DailyTaskProjectModel;

  factory DailyTaskProjectModel.fromJson(Map<String, dynamic> json) =>
      _$DailyTaskProjectModelFromJson(json);
}

@freezed
class DailyTaskProjectStagesModel with _$DailyTaskProjectStagesModel {
  const factory DailyTaskProjectStagesModel({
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
  }) = _DailyTaskProjectStagesModel;

  factory DailyTaskProjectStagesModel.fromJson(Map<String, dynamic> json) =>
      _$DailyTaskProjectStagesModelFromJson(json);
}

@freezed
class DailyPendingRequestsModel with _$DailyPendingRequestsModel {
  const factory DailyPendingRequestsModel({
    List<DailyPendingRequestsDataModel?>? data,
  }) = _DailyPendingRequestsModel;

  factory DailyPendingRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$DailyPendingRequestsModelFromJson(json);
}

@freezed
class DailyPendingRequestsDataModel with _$DailyPendingRequestsDataModel {
  const factory DailyPendingRequestsDataModel({
    int? id,
    String? name,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    int? type,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') dynamic repliedDate,
    @JsonKey(name: 'replied_time') dynamic repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _DailyPendingRequestsDataModel;

  factory DailyPendingRequestsDataModel.fromJson(Map<String, dynamic> json) =>
      _$DailyPendingRequestsDataModelFromJson(json);
}

@freezed
class DailyAcceptedRequestsModel with _$DailyAcceptedRequestsModel {
  const factory DailyAcceptedRequestsModel({
    List<DailyAcceptedRequestsDataModel?>? data,
  }) = _DailyAcceptedRequestsModel;

  factory DailyAcceptedRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$DailyAcceptedRequestsModelFromJson(json);
}

@freezed
class DailyAcceptedRequestsDataModel with _$DailyAcceptedRequestsDataModel {
  const factory DailyAcceptedRequestsDataModel({
    int? id,
    String? name,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    int? type,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') String? repliedDate,
    @JsonKey(name: 'replied_time') String? repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _DailyAcceptedRequestsDataModel;

  factory DailyAcceptedRequestsDataModel.fromJson(Map<String, dynamic> json) =>
      _$DailyAcceptedRequestsDataModelFromJson(json);
}

@freezed
class DailyRejectedRequestsModel with _$DailyRejectedRequestsModel {
  const factory DailyRejectedRequestsModel({
    List<dynamic>? data,
  }) = _DailyRejectedRequestsModel;

  factory DailyRejectedRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$DailyRejectedRequestsModelFromJson(json);
}
