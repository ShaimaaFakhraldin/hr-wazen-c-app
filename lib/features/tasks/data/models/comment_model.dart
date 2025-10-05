import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/data/models/created_by_model.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';

part 'comment_model.freezed.dart';

part 'comment_model.g.dart';

@freezed
abstract class CommentModel with _$CommentModel {
  const factory CommentModel({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'auther') Auther? auther,
    @JsonKey(name: 'task') Task? task,
    @JsonKey(name: 'task_id') @Default(0) int taskId,
    @JsonKey(name: 'comment') @Default('') String comment,
    @JsonKey(name: 'comment_id') dynamic commentId,
    @JsonKey(name: 'replies') @Default([]) List<dynamic> replies,
    @JsonKey(name: 'mentions') @Default([]) List<dynamic> mentions,
    @JsonKey(name: 'created_at') @Default('') String createdAt,
  }) = _CommentModel;

  factory CommentModel.fromJson(Map<String, Object?> json) =>
      _$CommentModelFromJson(json);

  static List<AvatarModel> convertUsersToAvatars(
    List<CommentModel> users,
  ) {
    return users
        .map(
          (user) => AvatarModel(
            id: '${user.auther?.id}',
            name: user.auther?.username ?? 'Wazen',
            imageUrl: user.auther?.avatarUrl,
          ),
        )
        .toList();
  }
}

@freezed
abstract class Task with _$Task {
  const factory Task({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'companyId') @Default(0) int companyId,
    @JsonKey(name: 'stageId') @Default(0) int stageId,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'description') dynamic description,
    @JsonKey(name: 'startDate') @Default('') String startDate,
    @JsonKey(name: 'endDate') @Default('') String endDate,
    @JsonKey(name: 'estimation') dynamic estimation,
    @JsonKey(name: 'taskId') dynamic taskId,
    @JsonKey(name: 'priority') @Default('') String priority,
    @JsonKey(name: 'trackTime') dynamic trackTime,
    @JsonKey(name: 'createdBy') CreatedByModel? createdBy,
    @JsonKey(name: 'position') @Default(0) int position,
    @JsonKey(name: 'color') dynamic color,
    @JsonKey(name: 'createdAt') @Default('') String createdAt,
  }) = _Task;

  factory Task.fromJson(Map<String, Object?> json) => _$TaskFromJson(json);
}

@freezed
abstract class Auther with _$Auther {
  const factory Auther({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'username') @Default('') String username,
    @JsonKey(name: 'email') @Default('') String email,
    @JsonKey(name: 'avatarUrl') @Default('') String avatarUrl,
  }) = _Auther;

  factory Auther.fromJson(Map<String, Object?> json) => _$AutherFromJson(json);
}
