import 'package:freezed_annotation/freezed_annotation.dart';

part 'time_line_model.freezed.dart';

part 'time_line_model.g.dart';

@freezed
class TimeLineModel with _$TimeLineModel {
  const factory TimeLineModel({
    TimeLineModelAttendanceModel? attendance,
    TimeLineModelTaskModel? task,
    TimeLineModelNewsModel? news,
    @JsonKey(name: 'pending_requests') RequestsModel? pendingRequests,
    @JsonKey(name: 'accepted_requests') RequestsModel? acceptedRequests,
    @JsonKey(name: 'rejected_requests') RequestsModel? rejectedRequests,
  }) = _TimeLineModel;

  factory TimeLineModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelFromJson(json);

  factory TimeLineModel.mock() => TimeLineModel.fromJson({
    'attendance': {
      'date': '2025-10-08',
      'shift_no': 1,
      'allow_breaks': 1,
      'allow_fingerprint_verification': 1,
      'time_A': '08:00 AM',
      'breaks_first_period': [],
      'time_B': '12:00 PM',
      'time_C': '01:00 PM',
      'breaks_second_period': [
        {'start': '03:00 PM', 'end': '03:15 PM'},
      ],
      'time_D': '05:00 PM',
    },
    'task': {
      'id': 101,
      'companyId': 1,
      'stageId': 5,
      'stage': {
        'id': 5,
        'companyId': 1,
        'category': 'Development',
        'name': 'In Progress',
        'description': 'Task is currently being developed',
        'isDefault': 0,
        'position': 2,
        'color': '#00FF00',
        'percentage': 60,
        'collapsed': false,
      },
      'name': 'Mock TimeLine Task',
      'description': 'This is a mock task for testing timeline view',
      'startDate': '2025-10-01',
      'endDate': '2025-10-10',
      'priority': 'High',
      'createdBy': {
        'id': 10,
        'username': 'creator',
        'email': 'creator@example.com',
        'avatar': 'https://example.com/avatar.png',
      },
      'position': 1,
      'createdAt': '2025-10-01T10:00:00Z',
      'project': {
        'id': 20,
        'companyId': 1,
        'name': 'Mock Project',
        'private': false,
        'stages': [
          {
            'id': 1,
            'companyId': 1,
            'category': 'Planning',
            'name': 'To Do',
            'color': '#E65100',
            'position': 1,
            'percentage': 0,
            'collapsed': false,
          },
          {
            'id': 2,
            'companyId': 1,
            'category': 'Development',
            'name': 'In Progress',
            'color': '#3D54AD',
            'position': 2,
            'percentage': 50,
            'collapsed': false,
          },
        ],
      },
    },
    'news': {
      'id': 301,
      'event_name': 'Company Achievement',
      'start_date': '2025-10-05',
      'end_date': '2025-10-05',
      'event_type': 'Announcement',
      'description': 'The company achieved a new milestone!',
      'see_it': false,
      'created_at': '2025-10-05T09:00:00Z',
    },
    'pending_requests': {
      'data': [
        {
          'id': 401,
          'name': 'Vacation Request',
          'company_id': 1,
          'company_no': 12345,
          'type': 1,
          'type_name': 'Leave',
          'transaction_type': 0,
          'transaction_date': '2025-10-07',
          'request_progress': 50,
          'request_progress_name': 'Pending',
          'created_at': '2025-10-07T10:00:00Z',
        },
      ],
    },
    'accepted_requests': {
      'data': [
        {
          'id': 501,
          'name': 'Remote Work Request',
          'company_id': 1,
          'company_no': 12345,
          'type': 2,
          'type_name': 'Remote Work',
          'transaction_type': 1,
          'transaction_date': '2025-09-20',
          'request_progress': 100,
          'request_progress_name': 'Accepted',
          'replied_date': '2025-09-21',
          'replied_time': '10:00 AM',
          'created_at': '2025-09-20T09:00:00Z',
        },
      ],
    },
    'rejected_requests': {
      'data': [
        {
          'id': 601,
          'name': 'Late Check-In Request',
          'reason': 'Not justified',
          'created_at': '2025-09-15T08:30:00Z',
        },
      ],
    },
  });
}

@freezed
class TimeLineModelAttendanceModel with _$TimeLineModelAttendanceModel {
  const factory TimeLineModelAttendanceModel({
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
    List<TimeLineModelAttendanceBreaksSecondPeriodModel?>? breaksSecondPeriod,
    @JsonKey(name: 'time_D') String? timeD,
  }) = _TimeLineModelAttendanceModel;

  factory TimeLineModelAttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelAttendanceModelFromJson(json);
}

@freezed
class TimeLineModelAttendanceBreaksSecondPeriodModel
    with _$TimeLineModelAttendanceBreaksSecondPeriodModel {
  const factory TimeLineModelAttendanceBreaksSecondPeriodModel({
    String? start,
    String? end,
  }) = _TimeLineModelAttendanceBreaksSecondPeriodModel;

  factory TimeLineModelAttendanceBreaksSecondPeriodModel.fromJson(
    Map<String, dynamic> json,) =>
      _$TimeLineModelAttendanceBreaksSecondPeriodModelFromJson(json);
}

@freezed
class TimeLineModelTaskModel with _$TimeLineModelTaskModel {
  const factory TimeLineModelTaskModel({
    int? id,
    int? companyId,
    int? stageId,
    TimeLineModelTaskStageModel? stage,
    String? name,
    String? description,
    String? startDate,
    String? endDate,
    dynamic estimation,
    dynamic taskId,
    String? priority,
    dynamic trackTime,
    TimeLineModelTaskCreatedByModel? createdBy,
    int? position,
    dynamic color,
    String? createdAt,
    TimeLineModelTaskProjectModel? project,
  }) = _TimeLineModelTaskModel;

  factory TimeLineModelTaskModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelTaskModelFromJson(json);
}

@freezed
class TimeLineModelTaskStageModel with _$TimeLineModelTaskStageModel {
  const factory TimeLineModelTaskStageModel({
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
  }) = _TimeLineModelTaskStageModel;

  factory TimeLineModelTaskStageModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelTaskStageModelFromJson(json);
}

@freezed
class TimeLineModelTaskCreatedByModel with _$TimeLineModelTaskCreatedByModel {
  const factory TimeLineModelTaskCreatedByModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _TimeLineModelTaskCreatedByModel;

  factory TimeLineModelTaskCreatedByModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelTaskCreatedByModelFromJson(json);
}

@freezed
class TimeLineModelTaskProjectModel with _$TimeLineModelTaskProjectModel {
  const factory TimeLineModelTaskProjectModel({
    int? id,
    int? companyId,
    String? name,
    dynamic description,
    bool? private,
    dynamic startDate,
    dynamic endDate,
    List<TimeLineModelTaskProjectStagesModel?>? stages,
    dynamic moduleId,
    dynamic moduleType,
  }) = _TimeLineModelTaskProjectModel;

  factory TimeLineModelTaskProjectModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelTaskProjectModelFromJson(json);
}

@freezed
class TimeLineModelTaskProjectStagesModel
    with _$TimeLineModelTaskProjectStagesModel {
  const factory TimeLineModelTaskProjectStagesModel({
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
  }) = _TimeLineModelTaskProjectStagesModel;

  factory TimeLineModelTaskProjectStagesModel.fromJson(
    Map<String, dynamic> json,
  ) => _$TimeLineModelTaskProjectStagesModelFromJson(json);
}

@freezed
class TimeLineModelNewsModel with _$TimeLineModelNewsModel {
  const factory TimeLineModelNewsModel({
    int? id,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'event_type') String? eventType,
    String? description,
    @JsonKey(name: 'see_it') bool? seeIt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _TimeLineModelNewsModel;

  factory TimeLineModelNewsModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineModelNewsModelFromJson(json);
}

@freezed
class RequestsModel with _$RequestsModel {
  const factory RequestsModel({
    @JsonKey(name: 'data') @Default([]) List<RequestsDataModel> data,
  }) = _RequestsModel;

  factory RequestsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$RequestsModelFromJson(json);
}

@freezed
class RequestsDataModel with _$RequestsDataModel {
  const factory RequestsDataModel({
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
  }) = _RequestsDataModel;

  factory RequestsDataModel.fromJson(
    Map<String, dynamic> json,) => _$RequestsDataModelFromJson(json);
}
