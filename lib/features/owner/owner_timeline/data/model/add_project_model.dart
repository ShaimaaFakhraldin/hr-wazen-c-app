import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_project_model.freezed.dart';

part 'add_project_model.g.dart';

@freezed
abstract class AddProjectModel with _$AddProjectModel {
  const factory AddProjectModel({
    String? name,
    String? description,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    bool? private,
  }) = _AddProjectModel;

  factory AddProjectModel.fromJson(Map<String, dynamic> json) =>
      _$AddProjectModelFromJson(json);
}
