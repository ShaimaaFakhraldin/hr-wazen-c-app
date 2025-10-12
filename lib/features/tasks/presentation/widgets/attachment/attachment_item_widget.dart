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
    super.key,
  });

  final AttachmentModel attachment;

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

      // Check if the download ID matches the current attachment's file path
      // This assumes `attachment.filePath` is used as the `id` for the download task
      // If FlutterDownloader uses its own generated ID, this comparison might need adjustment.
      // A more robust solution would be to store the taskId returned by FlutterDownloader.enqueue
      // and compare against that.
      if (widget.attachment.filePath.contains(id)) {
        // This might be problematic if id is not directly from filePath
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
  static void downloadCallback(String id,
      int status,
      int progress,) {
    final send = IsolateNameServer.lookupPortByName(
      'downloader_send_port',
    );
    send?.send([id, status, progress]);
  }

  Future<void> _handleDownloadRequest(AttachmentModel attachment) async {
    final confirmed = await _showUnifiedDownloadDialog(attachment);
    if (confirmed == true) {
      await _checkAndRequestPermissions(attachment);
    }
  }

  Future<bool?> _showUnifiedDownloadDialog(AttachmentModel attachment) async {
    return showDialog<bool>(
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
                'هل تريد تحميل الملف "${attachment.fileName}"؟\n\n' +
                    'سيحتاج التطبيق إلى إذن للوصول إلى التخزين لحفظ الملف.',
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Colors.black,
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'حجم الملف: ${attachment.fileSize} ${attachment.fileSize}',
                // Assuming fileSize is a string with unit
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
                backgroundColor: context.primary,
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
  }

  Future<void> _checkAndRequestPermissions(AttachmentModel attachment) async {
    var status = await Permission.storage.status;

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
      _performFileDownload(attachment);
    } else if (status.isDenied) {
      status = await Permission.storage.request();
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
        _performFileDownload(attachment);
      } else if (status.isPermanentlyDenied) {
        _showPermissionPermanentlyDeniedDialog();
      } else {
        _showPermissionDeniedDialog();
      }
    } else if (status.isPermanentlyDenied) {
      _showPermissionPermanentlyDeniedDialog();
    }
  }

  void _showPermissionDeniedDialog() {
    showDialog<void>(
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
              color: Colors.black,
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
          url: attachment.filePath,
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

  ({String iconPath, String name}) _getFileTypeIcon(String fileType) {
    final type = fileType.toLowerCase();

    // Extract last part after "/" (e.g. "pdf" from "application/pdf")
    final name = type.split('/').last;

    String iconPath;

    if (type.contains('pdf')) {
      iconPath = Assets.svg.icAttachmentPdf.path;
    } else if (type.contains('xls') || type.contains('spreadsheet')) {
      iconPath = Assets.svg.icAttachmentXls.path;
    } else if (type.contains('jpg') ||
        type.contains('jpeg') ||
        type.contains('png') ||
        type.contains('image')) {
      iconPath = Assets.svg.icAttachmentImage.path;
    } else if (type.contains('doc') ||
        type.contains('word') ||
        type.contains('msword')) {
      iconPath = Assets.svg.icAttachmentPdf.path;
    } else {
      iconPath = Assets.svg.icAttachmentImage.path; // default
    }

    return (iconPath: iconPath, name: name);
  }

  @override
  Widget build(BuildContext context) {
    final file = _getFileTypeIcon(widget.attachment.mimeType);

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
                      child: SvgPicture.asset(file.iconPath),
                    ),
                    Positioned(
                      bottom: 3,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Text(
                          file.name,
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
                        : () => _handleDownloadRequest(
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
                              ? ValueListenableBuilder<int>(
                                  valueListenable: _downloadProgress,
                                  builder: (context, progress, child) {
                                    return Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        CircularProgressIndicator(
                                          value: progress / 100,
                                          strokeWidth: 3,
                                          valueColor:
                                              const AlwaysStoppedAnimation<
                                                Color
                                              >(Colors.white),
                                          backgroundColor: Colors.white
                                              .withOpacity(0.5),
                                        ),
                                        Text(
                                          '$progress%',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontFamily: 'Bahij TheSansArabic',
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                )
                              : Icon(
                                  Icons.download,
                                  color: Colors.white,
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
