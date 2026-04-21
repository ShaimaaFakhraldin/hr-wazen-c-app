import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/reports.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/project/main_card_widget.dart';
import 'package:photo_view/photo_view.dart';
import 'package:url_launcher/url_launcher.dart';

class FilesListWidget extends StatelessWidget {
  const FilesListWidget({required this.docModel, super.key});
  final List<ReportsDataDataEntity> docModel;

  bool _isPdf(String path) => path.toLowerCase().endsWith('.pdf');

  Future<void> _openFile(BuildContext context, String path) async {
    if (path.isEmpty) return;

    if (_isPdf(path)) {
      final uri = Uri.parse(path);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } else {
      await showDialog<void>(
        context: context,
        builder: (_) => _ImageViewerDialog(url: path),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppDimens.fXS),
      itemCount: docModel.length,
      itemBuilder: (context, index) {
        final data = docModel[index];
        final path = data.path ?? '';
        return InkWell(
          onTap: () => _openFile(context, path),
          child: MainCardWidget(
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 48,
                      height: 48,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child:data.path == ''
                            ?SvgPicture.asset(Assets.svg.icAttachmentPdf.path,)
                            :Image.network(data.path ??''),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppDimens.fXS),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${data.attachableType}',
                            style: context.labelMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            '${data.description}',
                            style: context.labelSmall?.copyWith(
                              color: context.labelSmall?.color?.withValues(
                                alpha: .5,
                              ),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  alignment: AlignmentDirectional.centerEnd,
                  child:Text(
                    '${data.sizeInMb}',
                    style: context.labelSmall?.copyWith(
                      color: context.labelSmall?.color?.withValues(
                        alpha: .5,
                      ),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ImageViewerDialog extends StatelessWidget {
  const _ImageViewerDialog({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: Stack(
        children: [
          PhotoView(
            imageProvider: NetworkImage(url),
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 3,
            loadingBuilder: (_, __) => const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: AlignmentDirectional.topEnd,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: IconButton(
                  style: IconButton.styleFrom(backgroundColor: Colors.black45),
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
