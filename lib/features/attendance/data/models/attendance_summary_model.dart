import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_summary_model.freezed.dart';

part 'attendance_summary_model.g.dart';

@freezed
class AttendanceSummaryModel with _$AttendanceSummaryModel {
  const factory AttendanceSummaryModel({
    AttendanceSummaryTaskModel? task,
    dynamic news,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'pending_requests')
    AttendanceSummaryPendingRequestsModel? pendingRequests,
    @JsonKey(name: 'accepted_requests')
    AttendanceSummaryAcceptedRequestsModel? acceptedRequests,
    @JsonKey(name: 'rejected_requests')
    AttendanceSummaryRejectedRequestsModel? rejectedRequests,
  }) = _AttendanceSummaryModel;

  factory AttendanceSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceSummaryModelFromJson(json);
}

@freezed
class AttendanceSummaryTaskModel with _$AttendanceSummaryTaskModel {
  const factory AttendanceSummaryTaskModel({
    int? id,
    int? companyId,
    int? stageId,
    AttendanceSummaryTaskStageModel? stage,
    String? name,
    String? description,
    String? startDate,
    String? endDate,
    dynamic estimation,
    dynamic taskId,
    String? priority,
    dynamic trackTime,
    AttendanceSummaryTaskCreatedByModel? createdBy,
    int? position,
    dynamic color,
    String? createdAt,
    AttendanceSummaryTaskProjectModel? project,
  }) = _AttendanceSummaryTaskModel;

  factory AttendanceSummaryTaskModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceSummaryTaskModelFromJson(json);
}

@freezed
class AttendanceSummaryTaskStageModel with _$AttendanceSummaryTaskStageModel {
  const factory AttendanceSummaryTaskStageModel({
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
  }) = _AttendanceSummaryTaskStageModel;

  factory AttendanceSummaryTaskStageModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceSummaryTaskStageModelFromJson(json);
}

@freezed
class AttendanceSummaryTaskCreatedByModel
    with _$AttendanceSummaryTaskCreatedByModel {
  const factory AttendanceSummaryTaskCreatedByModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _AttendanceSummaryTaskCreatedByModel;

  factory AttendanceSummaryTaskCreatedByModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryTaskCreatedByModelFromJson(json);
}

@freezed
class AttendanceSummaryTaskProjectModel
    with _$AttendanceSummaryTaskProjectModel {
  const factory AttendanceSummaryTaskProjectModel({
    int? id,
    int? companyId,
    String? name,
    dynamic description,
    bool? private,
    dynamic startDate,
    dynamic endDate,
    List<AttendanceSummaryTaskProjectStagesModel?>? stages,
    dynamic moduleId,
    dynamic moduleType,
  }) = _AttendanceSummaryTaskProjectModel;

  factory AttendanceSummaryTaskProjectModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryTaskProjectModelFromJson(json);
}

@freezed
class AttendanceSummaryTaskProjectStagesModel
    with _$AttendanceSummaryTaskProjectStagesModel {
  const factory AttendanceSummaryTaskProjectStagesModel({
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
  }) = _AttendanceSummaryTaskProjectStagesModel;

  factory AttendanceSummaryTaskProjectStagesModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryTaskProjectStagesModelFromJson(json);
}

@freezed
class AttendanceSummaryPendingRequestsModel
    with _$AttendanceSummaryPendingRequestsModel {
  const factory AttendanceSummaryPendingRequestsModel({
    List<AttendanceSummaryPendingRequestsDataModel?>? data,
  }) = _AttendanceSummaryPendingRequestsModel;

  factory AttendanceSummaryPendingRequestsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryPendingRequestsModelFromJson(json);
}

@freezed
class AttendanceSummaryPendingRequestsDataModel
    with _$AttendanceSummaryPendingRequestsDataModel {
  const factory AttendanceSummaryPendingRequestsDataModel({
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
  }) = _AttendanceSummaryPendingRequestsDataModel;

  factory AttendanceSummaryPendingRequestsDataModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryPendingRequestsDataModelFromJson(json);
}

@freezed
class AttendanceSummaryAcceptedRequestsModel
    with _$AttendanceSummaryAcceptedRequestsModel {
  const factory AttendanceSummaryAcceptedRequestsModel({
    List<AttendanceSummaryAcceptedRequestsDataModel?>? data,
  }) = _AttendanceSummaryAcceptedRequestsModel;

  factory AttendanceSummaryAcceptedRequestsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryAcceptedRequestsModelFromJson(json);
}

@freezed
class AttendanceSummaryAcceptedRequestsDataModel
    with _$AttendanceSummaryAcceptedRequestsDataModel {
  const factory AttendanceSummaryAcceptedRequestsDataModel({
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
  }) = _AttendanceSummaryAcceptedRequestsDataModel;

  factory AttendanceSummaryAcceptedRequestsDataModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryAcceptedRequestsDataModelFromJson(json);
}

@freezed
class AttendanceSummaryRejectedRequestsModel
    with _$AttendanceSummaryRejectedRequestsModel {
  const factory AttendanceSummaryRejectedRequestsModel({
    List<dynamic>? data,
  }) = _AttendanceSummaryRejectedRequestsModel;

  factory AttendanceSummaryRejectedRequestsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AttendanceSummaryRejectedRequestsModelFromJson(json);
}
