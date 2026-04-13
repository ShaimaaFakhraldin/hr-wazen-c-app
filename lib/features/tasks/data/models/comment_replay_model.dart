import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_replay_model.freezed.dart';

part 'comment_replay_model.g.dart';

@freezed
abstract class CommentReplayModel with _$CommentReplayModel {
  const factory CommentReplayModel({
    int? id,
    CommentReplayAutherModel? auther,
    CommentReplayTaskModel? task,
    String? comment,
    @JsonKey(name: 'comment_id') int? commentId,
    List<dynamic>? mentions,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _CommentReplayModel;

  factory CommentReplayModel.fromJson(Map<String, dynamic> json) =>
      _$CommentReplayModelFromJson(json);
}

@freezed
abstract class CommentReplayAutherModel with _$CommentReplayAutherModel {
  const factory CommentReplayAutherModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _CommentReplayAutherModel;

  factory CommentReplayAutherModel.fromJson(Map<String, dynamic> json) =>
      _$CommentReplayAutherModelFromJson(json);
}

@freezed
abstract class CommentReplayTaskModel with _$CommentReplayTaskModel {
  const factory CommentReplayTaskModel({
    int? id,
    int? companyId,
    int? stageId,
    String? name,
    String? description,
    String? startDate,
    String? endDate,
    dynamic estimation,
    dynamic taskId,
    String? priority,
    dynamic trackTime,
    CommentReplayTaskCreatedByModel? createdBy,
    int? position,
    dynamic color,
    String? createdAt,
  }) = _CommentReplayTaskModel;

  factory CommentReplayTaskModel.fromJson(Map<String, dynamic> json) =>
      _$CommentReplayTaskModelFromJson(json);
}

@freezed
abstract class CommentReplayTaskCreatedByModel with _$CommentReplayTaskCreatedByModel {
  const factory CommentReplayTaskCreatedByModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _CommentReplayTaskCreatedByModel;

  factory CommentReplayTaskCreatedByModel.fromJson(Map<String, dynamic> json) =>
      _$CommentReplayTaskCreatedByModelFromJson(json);
}
