import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_notification_model.freezed.dart';
part 'owner_notification_model.g.dart';

@freezed
abstract class OwnerNotificationModel with _$OwnerNotificationModel {
  const factory OwnerNotificationModel({
    required String id,
    required String type,
    required OwnerNotificationDataModel data,
    @JsonKey(name: 'notifiable_type') String? notifiableType,
    @JsonKey(name: 'notifiable_id') int? notifiableId,
    @JsonKey(name: 'read_at') String? readAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _OwnerNotificationModel;

  factory OwnerNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$OwnerNotificationModelFromJson(json);

  /// Mock factory (for UI / testing)
  factory OwnerNotificationModel.mock() {
    return OwnerNotificationModel(
      id: 'mock-id',
      type: r'TaskManager\Notifications\Mentions',
      notifiableType: r'App\Models\User',
      notifiableId: 0,
      data: OwnerNotificationDataModel.mock(),
      createdAt: DateTime.now().toIso8601String(),
      updatedAt: DateTime.now().toIso8601String(),
    );
  }
}

@freezed
abstract class OwnerNotificationDataModel with _$OwnerNotificationDataModel {
  const factory OwnerNotificationDataModel({
    String? message,
    String? content,
    String? from,
    String? url,
  }) = _OwnerNotificationDataModel;

  factory OwnerNotificationDataModel.fromJson(Map<String, dynamic> json) =>
      _$OwnerNotificationDataModelFromJson(json);

  factory OwnerNotificationDataModel.mock() {
    return const OwnerNotificationDataModel(
      message: 'mentioned you in a comment',
      content: 'Mock content',
      from: 'Mock User',
      url: '',
    );
  }
}
