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

  /// 🧪 Mock data factory — useful for testing and UI previews
  factory AttachmentModel.mock() => const AttachmentModel(
    id: 1,
    companyId: 101,
    attachableId: 2025,
    attachableType: 'Task',
    fileName: 'mock_attachment.pdf',
    filePath: 'https://example.com/uploads/mock_attachment.pdf',
    mimeType: 'application/pdf',
    fileSize: 245678,
    uploadedBy: 12,
  );

  /// 🧪 Optional: generate multiple fake attachments for testing
  static List<AttachmentModel> mockList([int count = 3]) {
    return List.generate(count, (i) {
      return AttachmentModel(
        id: i + 1,
        companyId: 101,
        attachableId: 2000 + i,
        attachableType: 'Task',
        fileName: 'mock_file_$i.png',
        filePath: 'https://example.com/uploads/mock_file_$i.png',
        mimeType: 'image/png',
        fileSize: 1024 * (i + 1) * 100,
        uploadedBy: 100 + i,
      );
    });
  }
}
