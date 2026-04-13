import 'package:freezed_annotation/freezed_annotation.dart';

part 'activities_model.freezed.dart';
part 'activities_model.g.dart';

@freezed
abstract class ActivitiesModel with _$ActivitiesModel {
  const factory ActivitiesModel({
    int? id,
    ActivitiesCauserModel? causer,
    @JsonKey(name: 'subject_type') String? subjectType,
    @JsonKey(name: 'subject_id') int? subjectId,
    String? action,
    dynamic property,
    @JsonKey(name: 'old_value') @Default('') String oldValue,
    @JsonKey(name: 'new_value') @Default('') String newValue,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _ActivitiesModel;

  factory ActivitiesModel.fromJson(Map<String, dynamic> json) =>
      _$ActivitiesModelFromJson(json);

  /// ✅ Mock factory for testing or demo data
  factory ActivitiesModel.mock() => ActivitiesModel.fromJson({
    'id': 1,
    'causer': {
      'id': 10,
      'username': 'admin_user',
      'email': 'admin@example.com',
      'avatar': 'https://example.com/images/avatar_admin.png',
    },
    'subject_type': 'Task',
    'subject_id': 101,
    'action': 'updated',
    'property': {
      'field': 'status',
      'old': 'Pending',
      'new': 'Completed',
    },
    'old_value': 'Pending',
    'new_value': 'Completed',
    'created_at': '2025-04-01T10:00:00Z',
  });

  /// Optional utility to generate multiple mock activities
  static List<ActivitiesModel> mockList() => [
    ActivitiesModel.mock(),
    ActivitiesModel.mock().copyWith(
      id: 2,
      action: 'created',
      newValue: 'New Task Created',
      createdAt: '2025-04-02T09:30:00Z',
    ),
    ActivitiesModel.mock().copyWith(
      id: 3,
      action: 'deleted',
      oldValue: 'Old Task Removed',
      createdAt: '2025-04-03T15:45:00Z',
    ),
  ];
}

@freezed
abstract class ActivitiesCauserModel with _$ActivitiesCauserModel {
  const factory ActivitiesCauserModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _ActivitiesCauserModel;

  factory ActivitiesCauserModel.fromJson(Map<String, dynamic> json) =>
      _$ActivitiesCauserModelFromJson(json);
}
