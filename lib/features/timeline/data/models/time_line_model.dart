import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/tasks/data/models/created_by_model.dart';
import 'package:hr_wazen/features/tasks/data/models/project_model.dart';
import 'package:hr_wazen/features/tasks/data/models/stages_task_model.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';

part 'time_line_model.freezed.dart';
part 'time_line_model.g.dart';

@freezed
class TimeLineModel with _$TimeLineModel {
  const factory TimeLineModel({
    TimeLineAttendanceModel? attendance,
    TaskModel? task,
    EventsModel? news,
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
class TimeLineAttendanceModel with _$TimeLineAttendanceModel {
  const factory TimeLineAttendanceModel({
    String? date,
    @JsonKey(name: 'shift_no') int? shiftNo,
    @JsonKey(name: 'allow_breaks') int? allowBreaks,
    @JsonKey(name: 'allow_fingerprint_verification')
    int? allowFingerprintVerification,
    @JsonKey(name: 'time_A') String? timeA,
    @JsonKey(name: 'breaks_first_period')
    @Default([])
    List<BreaksSecondPeriod> breaksFirstPeriod,
    @JsonKey(name: 'time_B') String? timeB,
    @JsonKey(name: 'time_C') String? timeC,
    @JsonKey(name: 'breaks_second_period')
    @Default([])
    List<BreaksSecondPeriod> breaksSecondPeriod,
    @JsonKey(name: 'time_D') String? timeD,
  }) = _TimeLineAttendanceModel;

  factory TimeLineAttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$TimeLineAttendanceModelFromJson(json);
}

@freezed
class BreaksSecondPeriod with _$BreaksSecondPeriod {
  const factory BreaksSecondPeriod({
    String? start,
    String? end,
  }) = _BreaksSecondPeriod;

  factory BreaksSecondPeriod.fromJson(Map<String, dynamic> json) =>
      _$BreaksSecondPeriodFromJson(json);
}


@freezed
class RequestsModel with _$RequestsModel {
  const factory RequestsModel({
    @JsonKey(name: 'data') @Default([]) List<RequestsDataModel> data,
  }) = _RequestsModel;

  factory RequestsModel.fromJson(Map<String, dynamic> json) =>
      _$RequestsModelFromJson(json);
}

// ----------------------------------------
// Fix for dynamic type mismatch in JSON
// ----------------------------------------
int? parseInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  return null;
}

@freezed
class RequestsDataModel with _$RequestsDataModel {
  const factory RequestsDataModel({
    int? id,
    String? name,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(fromJson: parseInt) int? type,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_type', fromJson: parseInt) int? transactionType,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') dynamic repliedDate,
    @JsonKey(name: 'replied_time') dynamic repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _RequestsDataModel;

  factory RequestsDataModel.fromJson(Map<String, dynamic> json) =>
      _$RequestsDataModelFromJson(json);
}
