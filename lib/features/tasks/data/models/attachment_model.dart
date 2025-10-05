import 'package:freezed_annotation/freezed_annotation.dart';

part 'attachment_model.freezed.dart';

part 'attachment_model.g.dart';

@freezed
abstract class AttachmentModel with _$AttachmentModel {
  const factory AttachmentModel({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'companyId') @Default(0) int companyId,
    @JsonKey(name: 'attachableId') @Default(0) int attachableId,
    @JsonKey(name: 'attachableType') @Default('') String attachableType,
    @JsonKey(name: 'fileName') @Default('') String fileName,
    @JsonKey(name: 'filePath') @Default('') String filePath,
    @JsonKey(name: 'mimeType') @Default('') String mimeType,
    @JsonKey(name: 'fileSize') @Default(0) int fileSize,
    @JsonKey(name: 'uploadedBy') @Default(0) int uploadedBy,
  }) = _AttachmentModel;

  factory AttachmentModel.fromJson(Map<String, Object?> json) =>
      _$AttachmentModelFromJson(json);
}
