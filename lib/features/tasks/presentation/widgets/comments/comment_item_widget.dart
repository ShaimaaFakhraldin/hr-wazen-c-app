import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_model.dart';
import 'package:hr_wazen/features/tasks/data/models/comment_reply.dart';
import 'package:hr_wazen/features/tasks/presentation/cubits/tasks_cubit.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/comments/reply_item_widget.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/comments/user_avatar_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';
import 'package:hr_wazen/shared/project/directional_svg.dart';
import 'package:hr_wazen/shared/sheets/modal_sheet_wrapper.dart';

class CommentItemWidget extends StatelessWidget {
  const CommentItemWidget({
    required this.comment,
    required this.currentUserId,
    super.key,
  });

  final CommentModel comment;
  final int currentUserId;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main Comment
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info Row with Action Icons
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              margin: const EdgeInsets.symmetric(horizontal: 1),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                shadows: const [
                  BoxShadow(
                    color: Color(0x4C9B9B9B),
                    blurRadius: 5,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      UserAvatarWidget(
                          avatarUrl: comment.auther?.avatarUrl ?? "", size: 40),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            comment.auther?.username ?? '',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: context.primary,
                              fontFamily: 'Bahij TheSansArabic',
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            comment.comment,
                            style: TextStyle(
                              fontWeight: FontWeight.normal,
                              fontSize: 12,
                              color: context.colorScheme.secondary,
                              fontFamily: 'Bahij TheSansArabic',
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Action Icons (Edit and Delete) - Only for current user
                      if (comment.id == currentUserId)
                        Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF6B6B),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  // Delete comment functionality
                                  _showDeleteCommentDialog(
                                    comment.id,
                                    context,
                                    () {
                                      _deleteComment(comment.id, context);
                                    },
                                  );
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFF00BCD4),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  _showEditCommentDialog(comment, context, (
                                    commentId,
                                    newContent,
                                    context,
                                  ) {
                                    // _editComment(
                                    //   comment.id,
                                    //   newContent,
                                    //   context,
                                    // );
                                  });
                                },
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Comment Content
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: DirectionalSvg(
                          assetName: Assets.svg.icHighLight.path,
                          size: 19,

                          // colorFilter: widget.loading
                          //     ? ColorFilter.mode(
                          //   context.shimmerColor,
                          //   BlendMode.srcIn,
                          // )
                          //     : null,
                        ),
                      ),
                      // const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          comment.comment,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Bahij TheSansArabic',
                            fontWeight: FontWeight.w500,
                            height: 1.50,
                          ),
                        ),
                      ),

                      // // Timestamp and Reply Button Row
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        comment.createdAt,
                        // formatTimestamp(comment.createdAt.toFormattedDate()),
                        style: const TextStyle(
                          color: Color(0xFF636E72) /* Neutral- */,
                          fontSize: 12,
                          fontFamily: 'Bahij TheSansArabic',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      _buildReplyButton(comment, context),
                    ],
                  ),
                ],
              ),
            ),

            // const SizedBox(height: 12),
          ],
        ),
        // Replies Section
        if (comment.replies.isNotEmpty)
          Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 50,
                    alignment: AlignmentDirectional.centerEnd,
                    child: const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'الرد علي تعليق ',
                            style: TextStyle(
                              color: Color(0xFF636E72) /* Neutral- */,
                              fontSize: 12,
                              fontFamily: 'Bahij TheSansArabic',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: 'حسام محمد',
                            style: TextStyle(
                              color: Color(0xFFEA1C1C),
                              fontSize: 12,
                              fontFamily: 'Bahij TheSansArabic',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 16, left: 16),
                    child: Column(
                      children: [
                        // ...comment.replies.asMap().entries.map((entry) {
                        //   final i = entry.key;
                        //   final reply = entry.value;
                        //   return ReplyItemWidget(
                        //     reply: reply,
                        //     isFirst: i == 0,
                        //     isLast: i != comment.replies.length - 1,
                        //     currentUserId: currentUserId,
                        //   );
                        // }),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
      ],
    );
  }

  void _showEditCommentDialog(
    CommentModel comment,
    BuildContext context,
    void Function(String commentId, String newContent, BuildContext context)
    action,
  ) {
    final editController = TextEditingController(text: comment.comment);

    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          key: UniqueKey(),
          backgroundColor: AppColors.cardBackground,
          title: const Text(
            'تعديل التعليق',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: TextField(
            controller: editController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'عدّل تعليقك هنا...',
              hintStyle: const TextStyle(
                fontFamily: 'Bahij TheSansArabic',
                color: AppColors.secondaryText,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.dividerColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.accentColor),
              ),
            ),
            style: const TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              color: AppColors.primaryText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // editController.dispose();
              },
              child: const Text(
                'إلغاء',
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  color: AppColors.secondaryText,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (editController.text.trim().isNotEmpty) {
                  // action(comment.id, editController.text.trim(), context);
                }
                Navigator.of(context).pop();
                // editController.dispose();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'حفظ',
                style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteCommentDialog(int commentId,
    BuildContext context,
    void Function() action,
  ) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: const Text(
            'حذف التعليق',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          content: const Text(
            'هل أنت متأكد من حذف هذا التعليق؟',
            style: TextStyle(
              fontFamily: 'Bahij TheSansArabic',
              color: AppColors.primaryText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'إلغاء',
                style: TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  color: AppColors.secondaryText,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                action();
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B6B),
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'حذف',
                style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
              ),
            ),
          ],
        );
      },
    );
  }

  void _editComment(String commentId, String newContent, BuildContext context) {
    // context.read<TasksCubit>().onUpdateComment(comment, newContent);
    //
    // ScaffoldMessenger.of(context).showSnackBar(
    //   const SnackBar(
    //     content: Text(
    //       'تم تعديل التعليق بنجاح',
    //       style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
    //     ),
    //     backgroundColor: AppColors.accentColor,
    //   ),
    // );
  }

  void _deleteComment(int commentId, BuildContext context) {
    // context.read<TasksCubit>().onDeleteComment(comment);
    //
    // ScaffoldMessenger.of(context).showSnackBar(
    //   const SnackBar(
    //     content: Text(
    //       'تم حذف التعليق بنجاح',
    //       style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
    //     ),
    //     backgroundColor: Color(0xFFFF6B6B),
    //   ),
    // );
  }

  Widget _buildReplyButton(CommentModel commentId, BuildContext context) {
    return InkWell(
      onTap: () => _showAddReplyDialog(commentId, context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
        child: Icon(Icons.reply, size: 20, color: context.primary),
      ),
    );
  }

  void _showAddReplyDialog(CommentModel commentId, BuildContext context) {
    final replyController = TextEditingController();
    context.openBottomSheet(
      useSafeArea: true,
      child: BlocProvider.value(
        value: context.read<TasksCubit>(),
        child: ModalSheetWrapper(
          title: 'إضافة رد',
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              TextField(
                controller: replyController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'اكتب ردك هنا...',
                  hintStyle: const TextStyle(
                    fontFamily: 'Bahij TheSansArabic',
                    color: AppColors.secondaryText,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.dividerColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.accentColor),
                  ),
                ),
                style: const TextStyle(
                  fontFamily: 'Bahij TheSansArabic',
                  color: AppColors.primaryText,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // replyController.dispose();
                    },
                    child: const Text(
                      'إلغاء',
                      style: TextStyle(
                        fontFamily: 'Bahij TheSansArabic',
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ),
                  PrimaryButton(
                    onPressed: () {
                      if (replyController.text.trim().isNotEmpty) {
                        _addNewReply(
                          commentId,
                          replyController.text.trim(),
                          context,
                        );
                      }
                      Navigator.of(context).pop();
                      // replyController.dispose();
                    },

                    text: 'إرسال',
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _addNewReply(
    CommentModel commentId,
    String content,
    BuildContext context,
  ) {
    // final newReply = CommentReply(
    //   id: DateTime.now().millisecondsSinceEpoch.toString(),
    //   userId: currentUserId,
    //   userName: 'حسام محمد عبد العزيز',
    //   userTitle: 'مصمم تجربة المستخدم',
    //   avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
    //   content: content,
    //   timestamp: DateTime.now(),
    // );
    // context.read<TasksCubit>().onReplyComment(commentId, newReply);
    //
    // ScaffoldMessenger.of(context).showSnackBar(
    //   const SnackBar(
    //     content: Text(
    //       'تم إضافة الرد بنجاح',
    //       style: TextStyle(fontFamily: 'Bahij TheSansArabic'),
    //     ),
    //     backgroundColor: AppColors.accentColor,
    //   ),
    // );
  }
}
