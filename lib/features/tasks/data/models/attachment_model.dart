// Attachment Data Model
class AttachmentModel {
  AttachmentModel({
    required this.id,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    required this.fileSizeUnit,
    required this.downloadUrl,
  });
  final String id;
  final String fileName;
  final String fileType;
  final double fileSize;
  final String fileSizeUnit;
  final String downloadUrl;
}
