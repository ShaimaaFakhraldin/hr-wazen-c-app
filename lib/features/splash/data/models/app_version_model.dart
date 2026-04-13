import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_version_model.freezed.dart';
part 'app_version_model.g.dart';

@freezed
abstract class AppVersionModel with _$AppVersionModel {
  const factory AppVersionModel({
    String? baseVersion,
    String? build,
    String? link,
    String? version,
  }) = _AppVersionModel;

  factory AppVersionModel.fromJson(Map<String, Object?> json) =>
      _$AppVersionModelFromJson(json);
}
