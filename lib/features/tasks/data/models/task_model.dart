import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/data/models/assigned_users_model.dart';
import 'package:hr_wazen/features/tasks/data/models/attachment_model.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_model.dart';
import 'package:hr_wazen/features/tasks/data/models/created_by_model.dart';
import 'package:hr_wazen/features/tasks/data/models/project_model.dart';
import 'package:hr_wazen/features/tasks/data/models/stages_task_model.dart';

part 'task_model.freezed.dart';

part 'task_model.g.dart';

@freezed
abstract class TaskModel with _$TaskModel {
  const factory TaskModel({
    @JsonKey(name: 'assignedUsers')
    @Default([])
    List<AssignedUsersModel> assignedUsers,
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'companyId') @Default(0) int companyId,
    @JsonKey(name: 'stageId') @Default(0) int stageId,
    @JsonKey(name: 'stage') StagesTaskModel? stage,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'description') @Default('') String description,
    @JsonKey(name: 'startDate') @Default('') String startDate,
    @JsonKey(name: 'endDate') @Default('') String endDate,
    @JsonKey(name: 'priority') @Default('') String priority,
    @JsonKey(name: 'createdBy') CreatedByModel? createdBy,
    @JsonKey(name: 'position') @Default(0) int position,
    @JsonKey(name: 'createdAt') @Default('') String createdAt,
    @JsonKey(name: 'project') ProjectModel? project,
    @JsonKey(name: 'comments') @Default([]) List<CommentModel> comments,
    @JsonKey(name: 'can_edit') bool? canEdit,
    @JsonKey(name: 'files') @Default([])
    List<AttachmentModel> attachments,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, Object?> json) =>
      _$TaskModelFromJson(json);

  factory TaskModel.mock() => TaskModel.fromJson({
    'assignedUsers': [
      {
        'id': '1',
        'name': 'John Doe',
        'imageUrl': 'https://example.com/image.jpg',
        'backgroundColor': '#FFFFFF',
      },
    ],
    'id': 101,
    'companyId': 1,
    'stageId': 5,
    'stage': {
      'id': 5,
      'companyId': 1,
      'category': 'Development',
      'name': 'In Progress',
      'description': 'Task is being worked on',
      'isDefault': 0,
      'position': 2,
      'color': '#00FF00',
      'percentage': 50,
      'collapsed': false,
    },
    'name': 'Mock Task',
    'startDate': '2025-04-01',
    'endDate': '2025-04-10',
    'priority': 'High',
    'createdBy': {
      'id': 10,
      'username': 'creator',
      'email': 'creator@example.com',
    },
    'position': 1,
    'createdAt': '2025-04-01T10:00:00',
    'project': {
      'id': 20,
      'companyId': 1,
      'name': 'Mock Project',
      'private': false,
      'stages': [
        {
          'id': 5,
          'companyId': 1,
          'category': 'Development',
          'name': 'In Progress',
          'description': 'Task is being worked on',
          'isDefault': 0,
          'position': 2,
          'color': '#00FF00',
          'percentage': 50,
          'collapsed': false,
        },
      ],
    },
  });

  static List<Map<String, dynamic>> getEventsMap(List<TaskModel> tasks) {
    final eventsList = <Map<String, dynamic>>[];
    for (final task in tasks) {
      eventsList.add(task.toJson());
    }
    return eventsList;
  }

  static List<Color> getStatusColorList(List<TaskModel> tasks) {
    var colors = <Color>[];

    if (tasks.isNotEmpty) {
      tasks.first.project?.stages.forEach((stage) {
        colors.add(colorFromHex(stage.color));
      });
    } else {
      colors = const [
        Color(0xFFE65100),
        Color(0xFF3D54AD),
        Color(0xFF1B5E20),
        Color(0xFFB71C1C),
        Color(0xFFCCCCCC),
      ];
    }
    return colors;
  }
}
