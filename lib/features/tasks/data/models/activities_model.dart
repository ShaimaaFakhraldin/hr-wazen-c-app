import 'package:freezed_annotation/freezed_annotation.dart';

part 'activities_model.freezed.dart';

part 'activities_model.g.dart';

@freezed
class ActivitiesModel with _$ActivitiesModel {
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
}

@freezed
class ActivitiesCauserModel with _$ActivitiesCauserModel {
  const factory ActivitiesCauserModel({
    int? id,
    String? username,
    String? email,
    String? avatar,
  }) = _ActivitiesCauserModel;

  factory ActivitiesCauserModel.fromJson(Map<String, dynamic> json) =>
      _$ActivitiesCauserModelFromJson(json);
}
