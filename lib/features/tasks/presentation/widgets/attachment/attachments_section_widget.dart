import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/features/tasks/data/models/attachment_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/attachment/attachment_item_widget.dart';

class AttachmentsSectionWidget extends StatelessWidget {
  const AttachmentsSectionWidget({
    required this.attachments,
    required this.onDownload,
    super.key,
  });

  final List<AttachmentModel> attachments;
  final void Function(AttachmentModel) onDownload;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,

      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: attachments.isEmpty
          ? const Center(
              child: Text(
                'لا توجد مرفقات',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.secondaryText,
                  fontFamily: 'Bahij TheSansArabic',
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: attachments.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final attachment = attachments[index];
                return AttachmentItemWidget(
                  attachment: attachment,
                  onDownload: onDownload,
                );
              },
            ),
    );
  }
}
