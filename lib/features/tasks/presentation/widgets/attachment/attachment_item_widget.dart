import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/tasks/data/models/attachment_model.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class AttachmentItemWidget extends StatefulWidget {
  const AttachmentItemWidget({
    required this.attachment,
    required this.onDownload,
    super.key,
  });
  final AttachmentModel attachment;
  final void Function(AttachmentModel) onDownload;

  @override
  State<AttachmentItemWidget> createState() => _AttachmentItemWidgetState();
}

class _AttachmentItemWidgetState extends State<AttachmentItemWidget> {
  final ReceivePort _port = ReceivePort();
  final ValueNotifier<int> _downloadProgress = ValueNotifier<int>(0);
  final ValueNotifier<bool> _isDownloading = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _bindBackgroundIsolate();
    FlutterDownloader.registerCallback(downloadCallback);
  }

  @override
  void dispose() {
    _unbindBackgroundIsolate();
    _downloadProgress.dispose();
    _isDownloading.dispose();
    super.dispose();
  }

  void _bindBackgroundIsolate() {
    final isSuccess = IsolateNameServer.lookupPortByName(
      'downloader_send_port',
    );
    if (isSuccess != null) {
      IsolateNameServer.removePortNameMapping('downloader_send_port');
    }
    IsolateNameServer.registerPortWithName(
      _port.sendPort,
      'downloader_send_port',
    );
    _port.listen((dynamic data) {
      final id = data[0] as String;
      final status = DownloadTaskStatus.fromInt(data[1] as int);
      final progress = data[2] as int;

      if (widget.attachment.downloadUrl.contains(id)) {
        _downloadProgress.value = progress;

        if (status == DownloadTaskStatus.running) {
          _isDownloading.value = true;
        } else if (status == DownloadTaskStatus.complete) {
          _isDownloading.value = false;
          _downloadProgress.value = 0;
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'تم تحميل الملف "${widget.attachment.fileName}" بنجاح',
                  style: const TextStyle(fontFamily: 'Bahij TheSansArabic'),
                ),
                backgroundColor: const Color(0xFF66BB6A),
                duration: const Duration(seconds: 3),
              ),
            );
          }
        } else if (status == DownloadTaskStatus.failed) {
          _isDownloading.value = false;
          _downloadProgress.value = 0;
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'فشل تحميل الملف "${widget.attachment.fileName}"',
                  style: const TextStyle(fontFamily: 'Bahij TheSansArabic'),
                ),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 3),
              ),
            );
          }
        }
      }
    });
  }

  void _unbindBackgroundIsolate() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }

  @pragma('vm:entry-point')
  static void downloadCallback(
    String id,
    int status,
    int progress,
  ) {
    final send = IsolateNameServer.lookupPortByName(
      'downloader_send_port',
    );
    send?.send([id, status, progress]);
  }

  // Step 1: Show confirmation dialog
  void _showDownloadConfirmationDialog(AttachmentModel attachment) async {
    final shouldDownload = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: const Text(
            'تحميل الملف',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'هل تريد تحميل الملف "${attachment.fileName}"؟',
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'حجم الملف: ${attachment.fileSize} ${attachment.fileSizeUnit}',
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text(
                'إلغاء',
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00BCD4),
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'بدء التحميل',
                style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );

    if (shouldDownload == true) {
      _requestPermissionAndDownload(attachment);
    }
  }

  // Step 2: Request permission with dialog
  void _requestPermissionAndDownload(AttachmentModel attachment) async {
    // Show permission request dialog
    final shouldRequestPermission = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: const Text(
            'طلب الإذن',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          content: const Text(
            'يحتاج التطبيق إلى إذن للوصول إلى التخزين لحفظ الملف. هل تريد المتابعة؟',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text(
                'إلغاء',
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00BCD4),
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'موافق',
                style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );

    if (shouldRequestPermission != true) return;

    // Request storage permission
    final status = await Permission.storage.request();

    if (status.isGranted) {
      if (Platform.isAndroid &&
          await Permission.manageExternalStorage.isDenied) {
        final manageStorageStatus = await Permission.manageExternalStorage
            .request();
        if (!manageStorageStatus.isGranted) {
          _showPermissionDeniedDialog();
          return;
        }
      }
      // Permission granted, start download
      _performFileDownload(attachment);
    } else if (status.isPermanentlyDenied) {
      _showPermissionPermanentlyDeniedDialog();
    } else {
      _showPermissionDeniedDialog();
    }
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: const Text(
            'الإذن مطلوب',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          content: const Text(
            'يحتاج التطبيق إلى إذن الوصول للتخزين لتحميل الملفات. يرجى المحاولة مرة أخرى.',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'موافق',
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showPermissionPermanentlyDeniedDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          title: const Text(
            'الإذن مطلوب',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          content: const Text(
            'تم رفض إذن الوصول للتخزين بشكل دائم. يرجى الذهاب إلى إعدادات التطبيق لتفعيل الإذن.',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'إلغاء',
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00BCD4),
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'فتح الإعدادات',
                style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );
  }

  // Step 3: Perform download with progress
  void _performFileDownload(AttachmentModel attachment) async {
    if (!mounted) return;

    _isDownloading.value = true;
    _downloadProgress.value = 0;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'جاري تحميل الملف "${attachment.fileName}"...',
          style: const TextStyle(fontFamily: 'Bahij TheSansArabic'),
        ),
        backgroundColor: const Color(0xFF00BCD4),
        duration: const Duration(seconds: 2),
      ),
    );

    try {
      final externalDir = await getExternalStorageDirectory();
      if (externalDir != null) {
        await FlutterDownloader.enqueue(
          url: attachment.downloadUrl,
          savedDir: externalDir.path,
          fileName: attachment.fileName,
          showNotification: true,
          openFileFromNotification: true,
        );
      } else {
        _isDownloading.value = false;
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'فشل في الحصول على مجلد التحميل',
                style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      _isDownloading.value = false;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'حدث خطأ أثناء التحميل: ${e.toString()}',
              style: const TextStyle(fontFamily: 'Bahij TheSansArabic'),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  String _getFileTypeColor(String fileType) {
    switch (fileType.toUpperCase()) {
      case 'PDF':
        return Assets.svg.icAttachmentPdf.path; // Red
      case 'XLS':
      case 'XLSX':
        return Assets.svg.icAttachmentXls.path; // Red
      case 'JPG':
      case 'JPEG':
      case 'PNG':
        return Assets.svg.icAttachmentImage.path; // Red
      case 'DOC':
      case 'DOCX':
        return Assets.svg.icAttachmentPdf.path; // Red
      default:
        return Assets.svg.icAttachmentImage.path; // Red
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainCardWidget(
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 48,
                height: 48,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: SvgPicture.asset(
                        _getFileTypeColor(widget.attachment.fileType),
                      ),
                    ),
                    Positioned(
                      bottom: 3,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Text(
                          widget.attachment.fileType,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            fontFamily: 'Bahij TheSansArabic',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  widget.attachment.fileName,
                  style: const TextStyle(
                    color: Color(0xFF333333),
                    fontSize: 18,
                    fontFamily: 'Bahij TheSansArabic',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ValueListenableBuilder<bool>(
                valueListenable: _isDownloading,
                builder: (context, isDownloading, child) {
                  return InkWell(
                    onTap: isDownloading
                        ? null
                        : () => _showDownloadConfirmationDialog(
                            widget.attachment,
                          ),
                    borderRadius: BorderRadius.circular(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: isDownloading
                                ? Colors.grey
                                : context.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: isDownloading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(
                                  Icons.download,
                                  color: Colors.white,
                                  size: 24,
                                ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${widget.attachment.fileSize} ${widget.attachment.fileSizeUnit}',
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            color: const Color(0xFF4F4F4F),
                            fontSize: 12,
                            fontFamily: 'Bahij TheSansArabic',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
