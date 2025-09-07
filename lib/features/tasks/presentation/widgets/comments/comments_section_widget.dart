import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_model.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/comments/comment_item_widget.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';

class CommentsSectionWidget extends StatelessWidget {
  const CommentsSectionWidget({
    required this.comments,
    required this.onUpdate,
    required this.currentUserId,
    super.key,
  });
  final List<CommentModel> comments;
  final void Function(List<CommentModel>, String status) onUpdate;
  final String currentUserId;

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      verticalPadding: 0,
      child: Container(
        padding: const EdgeInsetsGeometry.only(bottom: 16),
        alignment: Alignment.topCenter,
        child: comments.isEmpty
            ? const Center(
                child: Text(
                  'لا توجد تعليقات بعد',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryText,
                    fontFamily: 'Bahij TheSansArabic',
                  ),
                ),
              )
            : ListView.separated(
                itemCount: comments.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final comment = comments[index];
                  return CommentItemWidget(
                    comment: comment,
                    currentUserId: currentUserId,
                  );
                },
              ),
      ),
    );
  }
}
