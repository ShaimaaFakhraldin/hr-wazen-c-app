import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';

part 'time_line_model.freezed.dart';

part 'time_line_model.g.dart';

@freezed
abstract class TimeLineModel with _$TimeLineModel {
  const factory TimeLineModel({
    @JsonKey(name: 'attendance') CurrentAttendanceModel? attendance,
    @JsonKey(name: 'task') TaskModel? task,
    @JsonKey(name: 'news') EventsModel? news,
    @JsonKey(name: 'pending_requests') RequestsModel? pendingRequests,
    @JsonKey(name: 'accepted_requests') RequestsModel? acceptedRequests,
    @JsonKey(name: 'rejected_requests') RequestsModel? rejectedRequests,
  }) = _TimeLineModel;

  factory TimeLineModel.fromJson(Map<String, Object?> json) =>
      _$TimeLineModelFromJson(json);

  factory TimeLineModel.mock() => TimeLineModel.fromJson({
    'attendance': {
      'date': '2025-11-19',
      'shift_no': 2,
      'allow_breaks': 1,
      'allow_fingerprint_verification': 1,
      'allow_fingerprint_overtime': 1,
      'group_name': 'مجموعة أ',
      'start_time_A': '06:59:00',
      'end_time_A': '13:59:00',
      'time_A': '',
      'breaks_first_period': [],
      'start_time_B': '14:00:00',
      'end_time_B': '17:00:00',
      'time_B': '',
      'start_time_C': '16:00:00',
      'end_time_C': '19:00:00',
      'time_C': '',
      'breaks_second_period': [],
      'start_time_D': '20:00:00',
      'end_time_D': '23:30:00',
      'time_D': '',
      'start_overtime': null,
      'end_overtime': null,
      'overtime_hours_minutes': null,
      'current_time': 'B',
      'current_time_name': 'انصراف فتره اولى',
    },
    'task': {
      'id': 3,
      'companyId': 1895,
      'stageId': 1,
      'stage': {
        'id': 1,
        'companyId': 1895,
        'category': 'not_started',
        'projectId': null,
        'name': 'للتنفيذ',
        'description': 'للتنفيذ',
        'isDefault': 0,
        'position': 1,
        'color': '#909399',
        'percentage': 0,
        'collapsed': false,
        'tasksCount': null,
        'hasCriteria': false,
      },
      'name': 'تصميم شاشة "تفاصيل الطلب" الموارد البشرية',
      'description':
          'إعداد تصميم UI لشاشة تعرض تفاصيل طلبات الإجازة أو السلف، تشمل: نوع الطلب، حالة الموافقة، المرفقات، وتاريخ الإنشاء.',
      'startDate': '2025-09-16',
      'endDate': null,
      'endTime': null,
      'estimation': null,
      'taskId': null,
      'priority': 'منخفض',
      'trackTime': null,
      'position': 1,
      'color': null,
      'createdAt': '2025-09-16T12:53:45.000000Z',
      'project': {
        'id': 1,
        'companyId': 1895,
        'name': 'مشروع سقيا',
        'description': null,
        'private': false,
        'startDate': null,
        'endDate': null,
        'stages': [
          {
            'id': 1,
            'companyId': 1895,
            'category': 'not_started',
            'projectId': null,
            'name': 'للتنفيذ',
            'description': 'للتنفيذ',
            'isDefault': 0,
            'position': 1,
            'color': '#909399',
            'percentage': 0,
            'collapsed': false,
            'tasksCount': null,
            'hasCriteria': false,
          },
          {
            'id': 2,
            'companyId': 1895,
            'category': 'active',
            'projectId': null,
            'name': 'قيد التنفيذ',
            'description': 'قيد التنفيذ',
            'isDefault': 0,
            'position': 2,
            'color': '#409eff',
            'percentage': 0,
            'collapsed': false,
            'tasksCount': null,
            'hasCriteria': false,
          },
          {
            'id': 3,
            'companyId': 1895,
            'category': 'closed',
            'projectId': null,
            'name': 'تم التنفيذ',
            'description': 'تم التنفيذ',
            'isDefault': 0,
            'position': 3,
            'color': '#67c23a',
            'percentage': 0,
            'collapsed': false,
            'tasksCount': null,
            'hasCriteria': false,
          },
        ],
        'moduleId': null,
        'moduleType': null,
      },
      'commentsCount': null,
    },
    'news': {
      'id': 10,
      'event_name': 'خبر رباعى الابعاد',
      'start_date': '2025-10-03',
      'end_date': '',
      'event_type': 'اخبار',
      'description':
          'سائق تاكسي مصري يعيد الركاب إلى نفس المكان بعد ساعة… لأن "العداد وقف"\n\nفي القاهرة سنة 2018، استقل راكبان تاكسي من وسط البلد متجهين إلى مدينة نصر. وبعد ساعة من اللف والدوران الغريب، اكتشفوا أن السائق رجع بيهم لنفس المكان اللي ركبوا منه!\nولما سألوه ليه عمل كده، قال بمنتهى الجدية:\n\n"العداد وقف عند رقم مش عاجبني، فقلت أرجّعه يدور تاني يمكن يتحرك!"\n\n',
      'see_it': true,
      'created_at': '2025-10-08T15:40:07.000000Z',
    },
    'pending_requests': {
      'data': [
        {
          'id': 22048,
          'name': 'طلب اجازة',
          'company_id': 1895,
          'company_no': 60021,
          'type': 1,
          'type_name': 'اجازة سنويه',
          'transaction_type': 18,
          'transaction_date': '2025-10-16',
          'request_progress': 0,
          'request_progress_name': 'طلب معلق',
          'replied_date': null,
          'replied_time': null,
          'created_at': '2025-10-16T12:53:15.000000Z',
        },
        {
          'id': 22047,
          'name': 'طلب اجازة',
          'company_id': 1895,
          'company_no': 60021,
          'type': 1,
          'type_name': 'اجازة سنويه',
          'transaction_type': 18,
          'transaction_date': '2025-10-15',
          'request_progress': 0,
          'request_progress_name': 'طلب معلق',
          'replied_date': null,
          'replied_time': null,
          'created_at': '2025-10-15T15:49:16.000000Z',
        },
      ],
    },
    'accepted_requests': {
      'data': [
        {
          'id': 603,
          'name': 'طلب صرف مالى',
          'company_id': 1895,
          'company_no': 60021,
          'type': 2,
          'type_name': 'سلفه',
          'transaction_type': 100,
          'transaction_date': '2025-05-02',
          'request_progress': 1,
          'request_progress_name': 'طلب مقبول',
          'replied_date': '2025-09-15',
          'replied_time': '00:00:00',
          'created_at': '2025-09-15T12:59:17.000000Z',
        },
        {
          'id': 21998,
          'name': 'طلب تبصيم',
          'company_id': 1895,
          'company_no': 60021,
          'type': 'A',
          'type_name': 'حضور فتره اولى',
          'transaction_type': 23,
          'transaction_date': '2025-09-07',
          'request_progress': 1,
          'request_progress_name': 'طلب مقبول',
          'replied_date': '2025-09-07',
          'replied_time': '17:43:09',
          'created_at': '2025-09-07T17:42:18.000000Z',
        },
      ],
    },
    'rejected_requests': {'data': []},
  });
}

@freezed
abstract class RequestsModel with _$RequestsModel {
  const factory RequestsModel({
    @JsonKey(name: 'data') @Default([]) List<RequestsDataModel> data,
  }) = _RequestsModel;

  factory RequestsModel.fromJson(Map<String, Object?> json) =>
      _$RequestsModelFromJson(json);
}

@freezed
abstract class RequestsDataModel with _$RequestsDataModel {
  const factory RequestsDataModel({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'company_id') @Default(0) int companyId,
    @JsonKey(name: 'company_no') @Default(0) int companyNo,
    @JsonKey(name: 'type') @Default(0) dynamic type,
    @JsonKey(name: 'type_name') @Default('') String typeName,
    @JsonKey(name: 'transaction_type') @Default(0) int transactionType,
    @JsonKey(name: 'transaction_date') @Default('') String transactionDate,
    @JsonKey(name: 'request_progress') @Default(0) int requestProgress,
    @JsonKey(name: 'request_progress_name')
    @Default('')
    String requestProgressName,
    @JsonKey(name: 'replied_date') @Default('') String repliedDate,
    @JsonKey(name: 'replied_time') @Default('') String repliedTime,
    @JsonKey(name: 'created_at') @Default('') String createdAt,
  }) = _RequestsDataModel;

  factory RequestsDataModel.fromJson(Map<String, Object?> json) =>
      _$RequestsDataModelFromJson(json);
}
