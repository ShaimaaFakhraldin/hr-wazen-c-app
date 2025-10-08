import 'package:freezed_annotation/freezed_annotation.dart';

part 'time_line_model.freezed.dart';

part 'time_line_model.g.dart';

@freezed
class TimeLineModel with _$TimeLineModel {
  const factory TimeLineModel({
    TimeLineAttendanceModel? attendance,
    TimeLineTaskModel? task,
    TimeLineNewsModel? news,
    @JsonKey(name: 'pending_requests')
    TimeLinePendingRequestsModel? pendingRequests,
    @JsonKey(name: 'accepted_requests')
    TimeLineAcceptedRequestsModel? acceptedRequests,
    @JsonKey(name: 'rejected_requests')
    TimeLineRejectedRequestsModel? rejectedRequests,
  }) = _TimeLineModel;

  factory TimeLineModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelFromJson(json);
}

@freezed
class TimeLineAttendanceModel with _$TimeLineAttendanceModel {
  const factory TimeLineAttendanceModel({
    String? date,
    @JsonKey(name: 'shift_no') int? shiftNo,
    @JsonKey(name: 'allow_breaks') int? allowBreaks,
    @JsonKey(name: 'allow_fingerprint_verification')
    int? allowFingerprintVerification,
    @JsonKey(name: 'time_A') String? timeA,
    @JsonKey(name: 'breaks_first_period') List<dynamic>? breaksFirstPeriod,
    @JsonKey(name: 'time_B') String? timeB,
    @JsonKey(name: 'time_C') String? timeC,
    @JsonKey(name: 'breaks_second_period')
    List<TimeLineAttendanceBreaksSecondPeriodModel?>? breaksSecondPeriod,
    @JsonKey(name: 'time_D') String? timeD,
  }) = _TimeLineAttendanceModel;

  factory TimeLineAttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineAttendanceModelFromJson(json);
}

@freezed
class TimeLineAttendanceBreaksSecondPeriodModel
    with _$TimeLineAttendanceBreaksSecondPeriodModel {
  const factory TimeLineAttendanceBreaksSecondPeriodModel({
    String? start,
    String? end,
  }) = _TimeLineAttendanceBreaksSecondPeriodModel;

  factory TimeLineAttendanceBreaksSecondPeriodModel.fromJson(
    Map<String, dynamic> json,
  ) => _$TimeLineAttendanceBreaksSecondPeriodModelFromJson(json);
}

@freezed
class TimeLineTaskModel with _$TimeLineTaskModel {
  const factory TimeLineTaskModel({
    int? id,
    int? companyId,
    int? stageId,
    TimeLineTaskStageModel? stage,
    String? name,
    String? description,
    String? startDate,
    String? endDate,
    dynamic estimation,
    dynamic taskId,
    String? priority,
    dynamic trackTime,
    TimeLineTaskCreatedByModel? createdBy,
    int? position,
    dynamic color,
    String? createdAt,
    TimeLineTaskProjectModel? project,
  }) = _TimeLineTaskModel;

  factory TimeLineTaskModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineTaskModelFromJson(json);
}

@freezed
class TimeLineTaskStageModel with _$TimeLineTaskStageModel {
  const factory TimeLineTaskStageModel({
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
  }) = _TimeLineTaskStageModel;

  factory TimeLineTaskStageModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineTaskStageModelFromJson(json);
}

@freezed
class TimeLineTaskCreatedByModel with _$TimeLineTaskCreatedByModel {
  const factory TimeLineTaskCreatedByModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _TimeLineTaskCreatedByModel;

  factory TimeLineTaskCreatedByModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineTaskCreatedByModelFromJson(json);
}

@freezed
class TimeLineTaskProjectModel with _$TimeLineTaskProjectModel {
  const factory TimeLineTaskProjectModel({
    int? id,
    int? companyId,
    String? name,
    dynamic description,
    bool? private,
    dynamic startDate,
    dynamic endDate,
    List<TimeLineTaskProjectStagesModel?>? stages,
    dynamic moduleId,
    dynamic moduleType,
  }) = _TimeLineTaskProjectModel;

  factory TimeLineTaskProjectModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineTaskProjectModelFromJson(json);
}

@freezed
class TimeLineTaskProjectStagesModel with _$TimeLineTaskProjectStagesModel {
  const factory TimeLineTaskProjectStagesModel({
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
  }) = _TimeLineTaskProjectStagesModel;

  factory TimeLineTaskProjectStagesModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineTaskProjectStagesModelFromJson(json);
}

@freezed
class TimeLineNewsModel with _$TimeLineNewsModel {
  const factory TimeLineNewsModel({
    int? id,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'event_type') String? eventType,
    String? description,
    @JsonKey(name: 'see_it') bool? seeIt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _TimeLineNewsModel;

  factory TimeLineNewsModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineNewsModelFromJson(json);
}

@freezed
class TimeLinePendingRequestsModel with _$TimeLinePendingRequestsModel {
  const factory TimeLinePendingRequestsModel({
    List<TimeLinePendingRequestsDataModel?>? data,
  }) = _TimeLinePendingRequestsModel;

  factory TimeLinePendingRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLinePendingRequestsModelFromJson(json);
}

@freezed
class TimeLinePendingRequestsDataModel with _$TimeLinePendingRequestsDataModel {
  const factory TimeLinePendingRequestsDataModel({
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
  }) = _TimeLinePendingRequestsDataModel;

  factory TimeLinePendingRequestsDataModel.fromJson(
    Map<String, dynamic> json,
  ) => _$TimeLinePendingRequestsDataModelFromJson(json);
}

@freezed
class TimeLineAcceptedRequestsModel with _$TimeLineAcceptedRequestsModel {
  const factory TimeLineAcceptedRequestsModel({
    List<TimeLineAcceptedRequestsDataModel?>? data,
  }) = _TimeLineAcceptedRequestsModel;

  factory TimeLineAcceptedRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineAcceptedRequestsModelFromJson(json);
}

@freezed
class TimeLineAcceptedRequestsDataModel
    with _$TimeLineAcceptedRequestsDataModel {
  const factory TimeLineAcceptedRequestsDataModel({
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
  }) = _TimeLineAcceptedRequestsDataModel;

  factory TimeLineAcceptedRequestsDataModel.fromJson(
    Map<String, dynamic> json,
  ) => _$TimeLineAcceptedRequestsDataModelFromJson(json);
}

@freezed
class TimeLineRejectedRequestsModel with _$TimeLineRejectedRequestsModel {
  const factory TimeLineRejectedRequestsModel({
    List<dynamic>? data,
  }) = _TimeLineRejectedRequestsModel;

  factory TimeLineRejectedRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineRejectedRequestsModelFromJson(json);
}
